From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: Remove test & runtime dependencies from build time closure tracking issue
Date: Tue, 07 Jan 2025 17:22:14 +0000
Message-ID: <272178.c2575845951@nixpkgs.nixlore.dev>
In-Reply-To: <272178@nixpkgs.nixlore.dev>
References: <272178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272178#issuecomment-2575845951
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge @adisbladis Hi. Sorry in advance, if I am annoying you too much with stupid questions. I am trying to get my head around some of the more arcane aspects of python packaging in nixpkgs.

Could you give a short explanation/summary for why do you think that this idea is impossible to implement with the current `nixpkgs` semantics for `python3Packages`?

Please correct me if I'm wrong, but if I am understanding correctly, your main issue with this approach is that we can't **completely** flatten the dependency graph because `python3.pkgs.foo` can appear as a standalone package, outside of `withPackages` / `buildEnv`/`requiredPythonModules`?

But do we really need to **completely** flatten the hierarchy? For example, consider the following dependency graph (assume that all derivations here are python packages specified in `dependencies` and are **not** required during build):

```mermaid
graph RL;
    D-->C;
    D-->B;
    C-->A;
    B-->A;
    E-->B;
```

Then, theoretically, each of the above derivations could be split into separate steps (4 steps in this hypothetical example, but the exact number might differ):

1) Build - this derivation produces either an `whl` or an unpacked (but UNPATCHED!) build result. It would only depend on packages specified in `build-system`.

2) Install (or maybe Fixup?) - this derivation unpacks the `whl` and patches all the shebangs/PATH/PYTHONPATHs, effectively creating an environment in which all the `dependencies` are available

3) Check - this output of this derivation is just a symlink to the output of the "Install" step, but the derivation only succeeds if the tests for this python package passed

4) Verify - similar to Check, the output is just a symlink to "Install", but the derivation only succeeds if "Check" steps of **all** `dependencies` passed

In particular, `python3.pkgs.foo` would actually refer to the "Verify" derivation, but the other 3 sub-derivations would also be exposed via `passthru`. This means that insisde of `buildPythonPackage`/`Application` we can access the results of the "Install" and "Check" phases.

The resulting build order graph would end up looking something like this:

```mermaid
graph RL;
    C_i-.->A_i;
    D_i-.->B_i;

    subgraph E [E]
    E_b(E build)==>E_i{{E install}}==>E_c(E check)==>E_v{{E verify}};
    end
    subgraph B [B]
    B_b(B build)==>B_i{{B install}}==>B_c(B check)==>B_v{{B verify}};
    end
    subgraph A [A]
    A_b(A build)==>A_i{{A install}}==>A_c(A check)==>A_v{{A verify}};
    end
    subgraph D [D]
    D_b(D build)==>D_i{{D install}}==>D_c(D check)==>D_v{{D verify}};
    end
    subgraph C [C]
    C_b(C build)==>C_i{{C install}}==>C_c(C check)==>C_v{{C verify}};
    end

    style A_i stroke-dasharray: 5 5;
    style B_i stroke-dasharray: 5 5;
    style C_i stroke-dasharray: 5 5;
    style D_i stroke-dasharray: 5 5;
    style E_i stroke-dasharray: 5 5;

    style A_v stroke-dasharray: 5 5;
    style B_v stroke-dasharray: 5 5;
    style C_v stroke-dasharray: 5 5;
    style D_v stroke-dasharray: 5 5;
    style E_v stroke-dasharray: 5 5;

    E_i-.->B_i;
    B_i-.->A_i;
    D_i-.->C_i;

    E_v-.->B_v;
    B_v-.->A_v;
    C_v-.->A_v;
    D_v-.->B_v;
    D_v-.->C_v;
```

Note that the non-flat "graph" dependencies are only present between the "small" dashed nodes (install and verify) while the big "expensive" nodes (build and check) don't depend on each other and can be executed in parallel.

So in the old setup, you could start to build nodes A, B and C only after D finished building and testing, but after splitting out build and check into their own derivations, you could now Build all 5 packages in parallel, then you quickly install/fixup the Built results (this dependency tree for this step is not flat, but it shouldn't matter since installation/patching is almost always quite trivial). After that you can Check all 5 packages in parallel and finally you do the almost-noop verify step just to propagate the Check results to `python3.pkgs.foo`-style standalone packages.

It seems to me that with this setup, most of the bonuses described in the "Motivations" section would still apply and `python3.pkgs.foo` would still be a "proper" package even without wrapping it with `requiredPythonModules`.

Is there something I am missing? Once again, sorry, and thank you for answering my questions)))

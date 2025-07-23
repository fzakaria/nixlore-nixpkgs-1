From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make CI fail when existing attributes are redefined as aliases
Date: Wed, 23 Jul 2025 13:06:24 +0000
Message-ID: <416240.c3108181040@nixpkgs.nixlore.dev>
In-Reply-To: <416240@nixpkgs.nixlore.dev>
References: <416240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416240#issuecomment-3108181040
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems this only came to light because:
- once merged, this ran from the target branch in other jobs as well
- these jobs, by chance, accessed this attribute during evaluation, thus triggering the error in `alias.nix`

The only job *before* merge that evaluates new aliases is "Eval / misc", which does this:

```yaml
      - name: Query nixpkgs with aliases enabled to check for basic syntax errors
        run: |
          time nix-env -I ./untrusted -f ./untrusted -qa '*' --option restrict-eval true --option allow-import-from-derivation false >/dev/null
```

Now, by definition this ignores all errors (I'm not exactly sure how it does that, but it does), because `aliases.nix` is **full** of errors. Expected errors. That means the "non-expected error" that this is:

```nix
  # Make sure that we are not shadowing something from all-packages.nix.
  checkInPkgs =
    n: alias:
    if builtins.hasAttr n super then throw "Alias ${n} is still in all-packages.nix" else alias;
```

... will also be ignored!

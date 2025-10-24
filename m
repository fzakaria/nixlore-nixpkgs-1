From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib/types: add `record` (simplified submodule)
Date: Fri, 24 Oct 2025 10:38:10 +0000
Message-ID: <334680.c3442441221@nixpkgs.nixlore.dev>
In-Reply-To: <334680@nixpkgs.nixlore.dev>
References: <334680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334680#issuecomment-3442441221
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Short note for this PR: Add tests for recursive records. 

Key difference: submodules dont have optional options. records can be fully optional.

-> This opens them up for defining (infinite) recursive types. That describe both finite and infinite values.

Usually recursive types have some kind of terminator, i.e. `nullOr recursion` then `null` acts as a terminator to stop the recursion.
`{ }` empty sets can currently be used as terminators (`attrsOf`, `empty submodule`); submodules with options cannot be used because their options are required to exist. With records that changes. 
A practical type can be defined using only `record` where the absence of a key terminates recursion.
Example

```nix
treeType = record { 
  optional.child =  treeType;
  required.payload = types.str;
};
# --- example finite value ---
treeValue = {
   child = { payload = "child"; } # absence of a further child
   payload = "parent";
}
# --- example infinite value ---
treeValue = {
   child = { payload = "child"; child = treeValue; } # self reference
   payload = "parent";
}
```

Q: how far do we need to support these recursive types? I.e. through `getSubOptions`

Similar/related to: #422272

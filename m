From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: patch `libxl` to search for `qemu-system-i386` properly
Date: Fri, 10 Oct 2025 12:32:40 +0000
Message-ID: <365890.rc2419889767@nixpkgs.nixlore.dev>
In-Reply-To: <365890.rc2418854588@nixpkgs.nixlore.dev>
References: <365890@nixpkgs.nixlore.dev> <365890.rc2418854588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365890#discussion_r2419889767
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
> @@ -186,6 +186,11 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      (replaceVars ./0002-scripts-external-executable-calls.patch scriptDeps)
>  
> +    (fetchpatch {
> +      url = "https://github.com/xen-project/xen/commit/f6281291704aa356489f4bd927cc7348a920bd01.diff";

I'm not sure if this is favorable. After all, it's not a plain download as XSA patches are.

```
(fetchpatch {
  url = "https://xenbits.xen.org/gitweb/?p=xen.git;a=patch;h=f6281291704aa356489f4bd927cc7348a920bd01";
  hash = "sha256-LH+68kxH/gxdyh45kYCPxKwk+9cztLrScpC2pCNQV2M=";
})
```

We discussed this before in previous comments. I mistakenly thought they were using cgit, but it's actually gitweb, and `a=patch` will make it render the commit in the Git patch format. However, the last time we looked into this, it was suffering from high loads and constantly throwing 503. Now it's running behind Anubis.

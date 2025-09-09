From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] segger-jlink: 810 -> 824, add Darwin support
Date: Tue, 09 Sep 2025 18:23:18 +0000
Message-ID: <397211.rc2334421031@nixpkgs.nixlore.dev>
In-Reply-To: <397211.rc2116293117@nixpkgs.nixlore.dev>
References: <397211@nixpkgs.nixlore.dev> <397211.rc2116293117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397211#discussion_r2334421031
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/segger-jlink/package.nix b/pkgs/by-name/se/segger-jlink/package.nix
> @@ -4,6 +4,11 @@
>    fetchurl,
>    callPackage,
>    autoPatchelfHook,
> +  cpio,
> +  gzip,
> +  makeWrapper,

I think as long as this works on macos (assuming @siraben tested it?), it shouldn't be a problem. I'd rather just wait for a treewide if there is an overall preference for the binary version of the wrappers. I'm not familiar enough with the macos execve limitation stuff to tell if its needed in this case.

@siraben could you either confirm or deny whether you've tested basic functionality of the executables that depend on these wrappers on macos?

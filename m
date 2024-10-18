From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modules/virtualisation: add shared options, merge various diskSize options
Date: Fri, 18 Oct 2024 09:22:28 +0000
Message-ID: <341058.rc1806178513@nixpkgs.nixlore.dev>
In-Reply-To: <341058@nixpkgs.nixlore.dev>
References: <341058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341058#discussion_r1806178513
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/macos-builder.nix b/nixos/modules/profiles/macos-builder.nix
> @@ -15,6 +20,19 @@ in
>    imports = [
>      ../virtualisation/qemu-vm.nix
>  
> +    (lib.mkRenamedOptionModuleWith {
> +      sinceRelease = 2411;

While I'm not a big fan of it, some of these `darwin-builder` options are effectively aliases grouped together for UX purposes. For consistency, could leave this option alone and make it set `virtualisation.diskSize`, following the other options as examples.
@Gabriella439, author of the module, wdyt? Should we standardize on generic options for these?
It would mesh with the generalization in https://github.com/NixOS/nixpkgs/pull/347255

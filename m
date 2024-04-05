From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-vsliveshare.vsliveshare: 1.0.5900 -> 1.0.5918
Date: Fri, 05 Apr 2024 23:44:30 +0000
Message-ID: <301921.rc1554435279@nixpkgs.nixlore.dev>
In-Reply-To: <301921.rc1554431415@nixpkgs.nixlore.dev>
References: <301921@nixpkgs.nixlore.dev> <301921.rc1554431415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301921#discussion_r1554435279
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/ms-vsliveshare.vsliveshare/default.nix b/pkgs/applications/editors/vscode/extensions/ms-vsliveshare.vsliveshare/default.nix
> @@ -1,54 +1,23 @@
> [...]
> +      --replace-fail '"xsel"' '"${xsel}/bin/xsel"'
>    '';
> 
>    meta = {
> -    description = "Live Share lets you achieve greater confidence at speed by streamlining collaborative editing, debugging, and more in real-time during development";
> +    description = "Real-time collaborative development for VS Code";
>      homepage = "https://aka.ms/vsls-docs";
> +    changelog = "https://marketplace.visualstudio.com/items/MS-vsliveshare.vsliveshare/changelog";

Duplicating my response to your previous review here:

> This isn't true; attributes appear in a logical order in derivations. For instance, typically `pname` and then `version` can be found, then `src`, patches, and so on; and `meta` can be found at the end. Likewise, the meta has its own ordering: `changelog` appears after `homepage` and before `license`; this can be seen [in the Nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#var-meta-changelog).

If you check that section of the manual, you can also see that `meta.broken` is listed at the end, as you have mentioned. If you want an example of this, see the [changelog attribute of the Git package](https://github.com/NixOS/nixpkgs/blob/88c619a6a356e641753668987df003f81ab6451a/pkgs/applications/version-management/git/default.nix#L383). I see that other VS Code extensions have the changelog attribute in alphabetical order, but IMO these are the ones getting it wrong, not mine.

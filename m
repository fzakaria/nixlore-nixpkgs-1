From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprlandPlugins.hyprfocus: fix build
Date: Fri, 03 Jan 2025 19:09:03 +0000
Message-ID: <370636.rc1902084098@nixpkgs.nixlore.dev>
In-Reply-To: <370636.patch.db3c2922ab7e@nixpkgs.nixlore.dev>
References: <370636@nixpkgs.nixlore.dev> <370636.patch.db3c2922ab7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370636#discussion_r1902084098
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprfocus.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprfocus.nix
> @@ -17,6 +18,13 @@ mkHyprlandPlugin hyprland {
>      hash = "sha256-qIl7opF7fA1ZmC91TGQ7D12tB7kHc6Sn9DrfUN6sbBY=";
>    };
>  
> +  patches = [
> +    (fetchpatch2 {
> +      url = "https://github.com/pyt0xic/hyprfocus/pull/15.diff";

```suggestion
      url = "https://github.com/pyt0xic/hyprfocus/commit/e7d9ee3c470b194fe16179ff2f16fc4233e928ef.patch";
```
If the PR changes then `15.diff` will change. Use the commit instead

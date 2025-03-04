From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hddfancontrol: 1.5.1->2.0.1
Date: Tue, 04 Mar 2025 17:50:25 +0000
Message-ID: <387029.rc1979940295@nixpkgs.nixlore.dev>
In-Reply-To: <387029.patch.6a791193b65a@nixpkgs.nixlore.dev>
References: <387029@nixpkgs.nixlore.dev> <387029.patch.6a791193b65a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387029#discussion_r1979940295
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/hddfancontrol.nix b/nixos/modules/services/hardware/hddfancontrol.nix
> @@ -7,16 +7,22 @@
> [...]
>  {
> -  options = {
> +  imports = [
> +    (lib.mkRemovedOptionModule [
> +      "services"
> +      "hddfancontrol"
> +      "smartctl"
> +    ] "This argument has been removed upstream, and smartctl is automatically used when necessary.")

```suggestion
    ] "smartctl is now automatically used when necessary which makes the option redundant.")
```

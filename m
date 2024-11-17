From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/apparmor: policy activation tristate and policy path support
Date: Sun, 17 Nov 2024 21:42:00 +0000
Message-ID: <356796.rc1845659405@nixpkgs.nixlore.dev>
In-Reply-To: <356796.patch.e87b9b1f3e4c@nixpkgs.nixlore.dev>
References: <356796@nixpkgs.nixlore.dev> <356796.patch.e87b9b1f3e4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356796#discussion_r1845659405
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/apparmor.nix b/nixos/modules/security/apparmor.nix
> @@ -1,23 +1,32 @@
> [...]
>    imports = [
> -    (mkRemovedOptionModule [ "security" "apparmor" "confineSUIDApplications" ] "Please use the new options: `security.apparmor.policies.<policy>.enable'.")
> -    (mkRemovedOptionModule [ "security" "apparmor" "profiles" ] "Please use the new option: `security.apparmor.policies'.")
> +    (mkRemovedOptionModule [
> +      "security"
> +      "apparmor"
> +      "confineSUIDApplications"
> +    ] "Please use the new options: `security.apparmor.policies.<policy>.enable'.")

```suggestion
    ] "Please use the new options: `security.apparmor.policies.<policy>.state'.")
```
AIUI the enable option was replaced by the tristate option.

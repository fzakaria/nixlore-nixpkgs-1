From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.decora-wifi: init at 1.4
Date: Sun, 30 Mar 2025 10:37:10 +0000
Message-ID: <394560.rc2020120754@nixpkgs.nixlore.dev>
In-Reply-To: <394560.patch.d56c66433cfb@nixpkgs.nixlore.dev>
References: <394560@nixpkgs.nixlore.dev> <394560.patch.d56c66433cfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394560#discussion_r2020120754
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/decora-wifi/default.nix b/pkgs/development/python-modules/decora-wifi/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  propagatedBuildInputs = with python313Packages; [ requests ];
> +
> +  meta = with lib; {
> +    description = "Python library for controlling Leviton Decora Smart Wi-Fi devices";
> +    homepage = "https://github.com/tlyakhov/python-decora_wifi";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.Continous ];
> +  };

```suggestion
  meta = {
    description = "Python library for controlling Leviton Decora Smart Wi-Fi devices";
    homepage = "https://github.com/tlyakhov/python-decora_wifi";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ Continous ];
  };
```

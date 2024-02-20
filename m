From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: fix krisp module
Date: Tue, 20 Feb 2024 21:50:33 +0000
Message-ID: <290077.rc1496571233@nixpkgs.nixlore.dev>
In-Reply-To: <290077.patch.f8d61c37dbf2@nixpkgs.nixlore.dev>
References: <290077@nixpkgs.nixlore.dev> <290077.patch.f8d61c37dbf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290077#discussion_r1496571233
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/fix-krisp.py b/pkgs/applications/networking/instant-messengers/discord/fix-krisp.py
> @@ -0,0 +1,114 @@
> [...]
> +
> +XDG_CONFIG_HOME = os.environ.get("XDG_CONFIG_HOME") or os.path.join(
> +    os.path.expanduser("~"), ".config"
> +)
> +
> +executable = f"{XDG_CONFIG_HOME}/@configDirName@/@version@/modules/discord_krisp/discord_krisp.node"
> +
> +if (not os.path.exists(Path(executable))):

```suggestion
if not Path(executable).exists():
```

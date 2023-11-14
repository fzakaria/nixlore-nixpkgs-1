From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-osd: init at unstable-2023-11-15
Date: Tue, 14 Nov 2023 22:44:20 +0000
Message-ID: <266323.rc1393401867@nixpkgs.nixlore.dev>
In-Reply-To: <266323.patch.e7e619d7835e@nixpkgs.nixlore.dev>
References: <266323@nixpkgs.nixlore.dev> <266323.patch.e7e619d7835e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266323#discussion_r1393401867
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-osd/package.nix b/pkgs/by-name/co/cosmic-osd/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +      "softbuffer-0.2.0" = "sha256-VD2GmxC58z7Qfu/L+sfENE+T8L40mvUKKSfgLmCTmjY=";
> +      "taffy-0.3.11" = "sha256-0hXOEj6IjSW8e1t+rvxBFX6V9XRum3QO2Des1XlHJEw=";
> +    };
> +  };
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ libxkbcommon wayland udev ];
> +

```suggestion

  postPatch = ''
    substituteInPlace src/subscriptions/polkit_agent_helper.rs \
      --replace '/usr/libexec/polkit-agent-helper-1' '/run/wrappers/bin/polkit-agent-helper-1'
  '';

```

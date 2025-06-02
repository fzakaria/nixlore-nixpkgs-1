From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Mon, 02 Jun 2025 14:24:59 +0000
Message-ID: <379731.rc2121314237@nixpkgs.nixlore.dev>
In-Reply-To: <379731.rc2120891036@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.rc2120891036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r2121314237
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix b/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix
> @@ -0,0 +1,49 @@
> [...]
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    warnings = lib.optionals (cfg.enable && config.programs.ssh.startAgent) [
> +      ''
> +        You have enabled both `programs.ssh.startAgent` and `services.gnome.gcr-ssh-agent.enable`.
> +        Enabling both of these options will cause undefined behavior (based on which of these options get
> +        evaluated first and take priority), as only one ssh agent can be used at a time.

No idea this is how it was rendered as well, but it makes sense since you can have an indefinite amounts of warnings as it's non blocking, but the first assertion that does not pass will error out.

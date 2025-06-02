From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Mon, 02 Jun 2025 11:41:33 +0000
Message-ID: <379731.rc2120891036@nixpkgs.nixlore.dev>
In-Reply-To: <379731.patch.69534a22570e@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.patch.69534a22570e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r2120891036
X-GitHub-Login: MattSturgeon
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

IDK if NixOS has any policy or preference, but as warnings are not markdown, I usually try to avoid "hard" line wrapping so that the terminal can render them as it prefers. If lines end up unreasonably long, I'd usually use some kinda semantic wrapping, putting line breaks after punctuation or at the end of a "thought".

Again, I'm not asking for changes, just sharing my thoughts on the subtle difference between stderr warnings and markdown docs.

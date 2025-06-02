From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Mon, 02 Jun 2025 11:51:54 +0000
Message-ID: <379731.rc2120920535@nixpkgs.nixlore.dev>
In-Reply-To: <379731.patch.69534a22570e@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.patch.69534a22570e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r2120920535
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix b/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  config = lib.mkIf cfg.enable {
> +    warnings = lib.optionals (cfg.enable && config.programs.ssh.startAgent) [
> +      ''
> +        You have enabled both `programs.ssh.startAgent` and `services.gnome.gcr-ssh-agent.enable`.
> +        Enabling both of these options will cause undefined behavior (based on which of these options get
> +        evaluated first and take priority), as only one ssh agent can be used at a time.
> +      ''

Very subtle, but this will add a trailing `"\n"` that (I believe) most NixOS warnings try to avoid.

When NixOS prints the warnings list, it effectively[^1] formats them as a bullet point list. So any tailing newlines show up as gaps in the list.

Not a big problem by any stretch of the imagination, and it definitely doesn't block the PR, but worth considering when writing warnings or assertions.

```suggestion
        evaluated first and take priority), as only one ssh agent can be used at a time.''
```

IMO the correct fix would be to change how nixos prints warnings. Perhaps it should use `lib.strings.trim` or `lib.strings.removeSuffix "\n"`. If I remember and get time, I'll open a PR to do that.

[^1]: For warnings, it uses `builtins.warn` [individually for each warning](https://github.com/NixOS/nixpkgs/blob/cb563c82f1236e58dc991a0a6cbc45393c121eff/lib/trivial.nix#L962), so each warning has an `"evaluation warning: "` prefix. For assertions it [formats](https://github.com/NixOS/nixpkgs/blob/cb563c82f1236e58dc991a0a6cbc45393c121eff/lib/asserts.nix#L198) them as bullet points and then throws the formatted list.

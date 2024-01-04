From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Thu, 04 Jan 2024 02:53:17 +0000
Message-ID: <274052.rc1441224693@nixpkgs.nixlore.dev>
In-Reply-To: <274052.r1803316313@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.r1803316313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1441224693
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,250 @@
> [...]
> +    managementRoom = mkOption {
> +      type = types.str;
> +      default = "#moderators:example.org";
> +      description = lib.mdDoc ''
> +        The room ID where people can use the bot. The bot has no access controls, so
> +        anyone in this room can use the bot - secure your room!
> +        This should be a room alias or room ID - not a matrix.to URL.
> +        Note: `draupnir` is fairly verbose - expect a lot of messages from it.

```suggestion
        The room ID or alias where moderators can use the bots functionality.

        The bot has no access controls, so anyone in this room can use the bot - secure this room!
```

- The first line should be on point. Further lines can expand on things.
- Saying it needs to be a room ID or alias is sufficient, we don't need to say what it shouldn't be.  
- The bot is as verbose as it needs to be, it only gets annoying with `verboseLogging` enabled

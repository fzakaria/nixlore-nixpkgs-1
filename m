From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-alertmanager: init module
Date: Sun, 16 Feb 2025 16:16:20 +0000
Message-ID: <378966.rc1957362095@nixpkgs.nixlore.dev>
In-Reply-To: <378966.patch.ce90b7889c4a@nixpkgs.nixlore.dev>
References: <378966@nixpkgs.nixlore.dev> <378966.patch.ce90b7889c4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378966#discussion_r1957362095
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-alertmanager.nix b/nixos/modules/services/matrix/matrix-alertmanager.nix
> @@ -0,0 +1,92 @@
> [...]
> +      type = lib.types.str;
> +      description = "Matrix user to use for the bot.";
> +      example = "@alertmanageruser:example.com";
> +    };
> +    matrixRooms = lib.mkOption {
> +      type = lib.types.listOf lib.types.str;
> +      description = ''
> +        Combination of Alertmanager receiver(s) and rooms for the bot to join.

Looking at this again, I suppose you could go even more structured here. For example:

```nix
matrixRooms = [
  {
    receivers = ["reciever1", "receiver2"];
    roomId = "!roomid@example.com";
  }
]
```

If you did this, you could even assert that roomId is a `strMatching "^!.+"` to enforce that people use a room ID.

I think this would be consistent with other nixos modules options, but as you're the module author, I defer to you on what you think is best.

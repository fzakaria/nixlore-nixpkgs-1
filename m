From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: error while loading secretFile
Date: Sat, 01 Mar 2025 14:51:13 +0000
Message-ID: <386112.c2692267820@nixpkgs.nixlore.dev>
In-Reply-To: <386112@nixpkgs.nixlore.dev>
References: <386112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386112#issuecomment-2692267820
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if we could configure PHP to send the `Warning` to the error log instead of to the page?

Looks like it's not quite that simple: I tried adding:

```
    phpOptions."display_errors" = "false";
    phpOptions."log_errors" = "true";
```

... it now correctly shows "Cannot decode /run/agenix/ncsecretsettings, because: Syntax error" in a 503 response, but the error still 'hangs around' for a while.

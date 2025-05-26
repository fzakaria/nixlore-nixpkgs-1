From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add `libconfuse` support to `pkgs.formats`
Date: Mon, 26 May 2025 01:35:16 +0000
Message-ID: <401565.c2908273698@nixpkgs.nixlore.dev>
In-Reply-To: <401565@nixpkgs.nixlore.dev>
References: <401565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401565#issuecomment-2908273698
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We would ideally end up coming to a common shared implementation, used by dovecot, libconfuse, and anything else that has a compatible config format.

The two formats seem to be pretty different in terms of syntax and features. Is that worth it? Compare https://doc.dovecot.org/2.3/configuration_manual/config_file/

> Perhaps, from the user's perspective. But from the serialiser's perspective it is a custom type with embedded metadata.

Ah right, from a serializer's perspective sure. I'm mainly concerned with getting the user-facing side solid, but yeah from the serializer side there is no question to me the flat attrset design is better.

In fact, if we're talking purely about the data format the serializer consumes and don't have to worry about keeping it consistent with the NixOS module options, I would even make the layout something like this, so that there are no reserved keys at all, and it is easier to handle:

```
{
  type = [{ # prev. section.type
    name = ...; # prev. section.name
    values = {...}; # prev. everything else
  }];
  type2 = {values = {...};}; # or without the list.
  # ...
}
```

which I suppose is closer to what is in your original comment, but type and name (or name and title, as in the OP) reversed, because the name is optional.

However I would *not* want this to be the layout for the NixOS options, because it's more annoying to write for little gain.

From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: make meta.position overridable
Date: Mon, 01 Jul 2024 15:45:28 +0000
Message-ID: <295973.r2151717661@nixpkgs.nixlore.dev>
In-Reply-To: <295973@nixpkgs.nixlore.dev>
References: <295973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295973#pullrequestreview-2151717661
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think it's pretty self-explanatory; the only sticky situation would be if things further in the `//` block would prevent overrides... but they _should_ prevent overrides actually.

This bit:
```
{
  # Expose the result of the checks for everyone to see.
  inherit (validity)
    unfree
    broken
    unsupported
    insecure
    ;

  available =
    validity.valid != "no"
    && (
      if config.checkMetaRecursively or false then all (d: d.meta.available or true) references else true
    );
}
```

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>

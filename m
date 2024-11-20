From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add defaultTo
Date: Wed, 20 Nov 2024 23:52:30 +0000
Message-ID: <357681.c2489776772@nixpkgs.nixlore.dev>
In-Reply-To: <357681@nixpkgs.nixlore.dev>
References: <357681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357681#issuecomment-2489776772
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Other ideas would be ...

I feel like these don't read all that well in regular function form, but would read great with the pipe operator:

```
null |> fallback "foo"
null |> otherwise "foo"
null |> orElse "foo"
null |> orNullable "foo"
```

vs.

```
fallback null "foo"
otherwise null "foo"
orElse null "foo"
orNullable null "foo"
```

Alas, we are not there yet... But maybe looking ahead?

As it stands, I feel like `coalesce`/`fallback` read the best imo.

Edit: Actually my assumption with the pipe operator might be wrong, need to re-check the RFC.

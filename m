From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Mon, 20 May 2024 18:38:40 +0000
Message-ID: <294504.c2120996990@nixpkgs.nixlore.dev>
In-Reply-To: <294504@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#issuecomment-2120996990
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm strongly against `libpq` being anything other than `libpq`. It's pointless and misleading. I'd rather see the alias removed.

If we can figure out the darwin LTO problem before we come to an agreement about the best way forward for a `libpq` package, then I might just split this part off into a separate PR. The splitting of outputs seems to be uncontroversial - and once we have sorted this out, I'd like to focus on building with meson.

---

I wrote myself further up:

> The only difference is that postgresql does not point to latest automatically. I'm unsure what the policy here actually is: When is this updated to point to v16?

If somebody could shed some light on the decision of not updating `postgresql` to v16, yet, that would be great. We could also just use the same code I wrote for the `libpq` alias, which always takes the latest major version automatically, and use it for the `postgresql` alias to have it up2date all the time. This would already solve the problem of "providing the latest libpq to all client apps".

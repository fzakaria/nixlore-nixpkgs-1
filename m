From: "james-atkins" <james-atkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mealie: 1.2.0 -> 1.7.0
Date: Wed, 12 Jun 2024 19:04:00 +0000
Message-ID: <314294.c2163717216@nixpkgs.nixlore.dev>
In-Reply-To: <314294@nixpkgs.nixlore.dev>
References: <314294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314294#issuecomment-2163717216
X-GitHub-Login: james-atkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, the reason I updated mealie was that I couldn't get unix socket auth to work in v1.2... In v1.7, you can use the `POSTGRES_URL_OVERRIDE` environment variable:

```
settings = {
  DB_ENGINE = "postgres";
  POSTGRES_URL_OVERRIDE = "postgresql://${database}:@/${database}?host=/run/postgresql";
};
```

You need the colon and @!

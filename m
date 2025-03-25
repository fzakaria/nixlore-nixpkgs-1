From: "streadway" <streadway@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heroku: 10.2.0 -> 10.4.0
Date: Tue, 25 Mar 2025 19:59:20 +0000
Message-ID: <390853.c2752378646@nixpkgs.nixlore.dev>
In-Reply-To: <390853@nixpkgs.nixlore.dev>
References: <390853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390853#issuecomment-2752378646
X-GitHub-Login: streadway
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A workaround for `heroku redis:cli` that works for public formations is:

```console
redis-cli --insecure --user default -u $(heroku config:get REDIS_URL -a APP_NAME | sed 's#://#://default#')
```

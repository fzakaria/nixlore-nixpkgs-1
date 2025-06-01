From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: 1.7.1 -> 1.8.0, modernize
Date: Sun, 01 Jun 2025 09:40:39 +0000
Message-ID: <412888.c2926904700@nixpkgs.nixlore.dev>
In-Reply-To: <412888@nixpkgs.nixlore.dev>
References: <412888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412888#issuecomment-2926904700
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marcin-serwin the `strflocaltime`check is giving me trouble:
```
+ TZ=Asia/Tokyo /build/jq-1.8.0/jq -b -rn '1731627341 | strflocaltime("%F %T %z %Z")'
+ r='2024-11-14 23:35:41 +0000 Asia'
+ '[' '2024-11-14 23:35:41 +0000 Asia' '!=' '2024-11-15 08:35:41 +0900 JST' ]
+ echo 'Incorrectly formatted local time'
Incorrectly formatted local time
```

You touched this upstream in https://github.com/jqlang/jq/pull/3203, and i know you are active in nixpkgs. Do you know why this explodes in the build environment and do you have an idea about a fix?

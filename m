From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Create yarnBuildHook and yarnConfigHook
Date: Wed, 03 Jul 2024 18:55:16 +0000
Message-ID: <318015.c2206989444@nixpkgs.nixlore.dev>
In-Reply-To: <318015@nixpkgs.nixlore.dev>
References: <318015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318015#issuecomment-2206989444
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh right thanks! To be more specific, it is due to the commit with the message:

```
fetch-yarn-deps: handle yarn.lock deps without a resolved url
```

I am quiet sure this commit shouldn't affect the output result of `electron`, hence I feel it will be safe to test these too attributes with that commit temporarily reverted.

After a few more small fixes, and testing these 2 attributes, they produced no significant `diff --recursive` outputs, and I tested both of them locally and they launch and behave OK. :heavy_check_mark:

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FR: Secret configuration in the immich service
Date: Thu, 23 Jan 2025 03:31:58 +0000
Message-ID: <369379.c2608773644@nixpkgs.nixlore.dev>
In-Reply-To: <369379@nixpkgs.nixlore.dev>
References: <369379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369379#issuecomment-2608773644
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would suggest something simpler like merging two JSON objects using jq. You could specify `settingsFile` which would recursively override everything in `settings`:
```
jq -s '.[0] * .[1]' ${format.generate "immich.json" cfg.settings} ${settingsFile}
```

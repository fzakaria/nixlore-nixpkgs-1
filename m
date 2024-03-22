From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: reduce closure size when using extra components
Date: Fri, 22 Mar 2024 07:32:55 +0000
Message-ID: <297933.c2014508157@nixpkgs.nixlore.dev>
In-Reply-To: <297933@nixpkgs.nixlore.dev>
References: <297933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297933#issuecomment-2014508157
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That small hack is replacing the symlink in place with a regular file without modifying the content. It was the simplest way I found to do that, without copying to a temporary file or using features that was only available on Linux. Or I guess the builder is using GNU `cp` so perhaps this could work:
```
cp --remove-destination {${google-cloud-sdk},$out}/google-cloud-sdk/bin/.gcloud-wrapped
```

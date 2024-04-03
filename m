From: "ejiek" <ejiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pulumi-resource-aws v6.28.1 (unstable)
Date: Wed, 03 Apr 2024 11:20:03 +0000
Message-ID: <300994.c2034302470@nixpkgs.nixlore.dev>
In-Reply-To: <300994@nixpkgs.nixlore.dev>
References: <300994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300994#issuecomment-2034302470
X-GitHub-Login: ejiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've dug a bit further. To get a better CDN guestimate.

```
drill api.pulumi.com
. . .
api.pulumi.com.	60	IN	A	13.227.219.5
api.pulumi.com.	60	IN	A	13.227.219.123
api.pulumi.com.	60	IN	A	13.227.219.16
api.pulumi.com.	60	IN	A	13.227.219.63
. . .
```

```
whois 13.227.219.5
. . .
Organization:   Amazon.com, Inc. (AMAZON-4)
. . .
```
Same for the rest of them. It might be safe safe to assume that we are dealing with AWS CDN.
I'm aware that there is GZIP compression option in CloudFront but I doubt it can be used to compress a tar archive.

Something dubious is happening. It might be that pulumi team uploaded a new version of a file while the old one is cached in some CDN locations. Which seems like a bad practice. Or there is something else. Either way it might happen again.

@jmastr @wrbbz Do you know a good way to communicate with pulumi team?

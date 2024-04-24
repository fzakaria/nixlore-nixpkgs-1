From: "neuschaefer" <neuschaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashprog: 1.0.1 -> 1.1
Date: Wed, 24 Apr 2024 11:14:01 +0000
Message-ID: <306490.rc1577712692@nixpkgs.nixlore.dev>
In-Reply-To: <306490.rc1577665587@nixpkgs.nixlore.dev>
References: <306490@nixpkgs.nixlore.dev> <306490.rc1577665587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306490#discussion_r1577712692
X-GitHub-Login: neuschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flashprog/package.nix b/pkgs/by-name/fl/flashprog/package.nix
> @@ -14,12 +14,12 @@
> [...]
> -  version = "1.0.1";
> +  version = "1.1";
>  
>    src = fetchgit {
>      url = "https://review.sourcearcade.org/flashprog";
> -    rev = "2ca11f9a4101ea230081d448ab2b570425b7f0bd";
> -    hash = "sha256-pm9g9iOJAKnzzY9couzt8RmqZFbIpKcO++zsUJ9o49U=";
> +    rev = "20dc8e2c0e04b06db2cc6a3b9072917bff11bee5";

> The referenced commit includes the version change to 1.1 in source code while the p1.1 tag is the point of branching of. See https://review.sourcearcade.org/plugins/gitiles/flashprog/+log/refs/heads/1.1.x/ for reference.


Ok, the structure I see in git is like this:

```   
      p1.1
------- o ----- o ------ o ---...    main
          \
           o --------- ...           1.1.x
```

So I would expect:

 - p1.1 is the 1.1 release (because it's tagged)
 - untagged commits are not releases, and won't be used as such
 - further releases such as p1.1.1 will be made on the 1.1.x branch
 - perhaps a p1.1.0 commit will be made on the 1.1.x branch? I don't know


So my irritation/confusion is just that an untagged commit is used as a release, when a tagged commit is right next to it. I'm probably missing something though, hence my questions.

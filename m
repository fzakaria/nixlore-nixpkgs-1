From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gradle: Drop init-deps.gradle script
Date: Tue, 18 Feb 2025 16:14:47 +0000
Message-ID: <383115.c2666187531@nixpkgs.nixlore.dev>
In-Reply-To: <383115@nixpkgs.nixlore.dev>
References: <383115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383115#issuecomment-2666187531
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the dependency to `bcpkix-jdk15on` 1.48 might originate from the usage of the [Android plugin](https://github.com/hyphanet/fred/blob/f937e1a4c966fbc8e07f68051b4395ade4a5c852/build.gradle#L7-L9). The version is resolved to [0.9.2](https://mvnrepository.com/artifact/com.android.tools.build/gradle/0.9.2), which depends on [builder:0.9.2](https://mvnrepository.com/artifact/com.android.tools.build/builder/0.9.2), which in turn depends on bcpkix-jdk15on 1.48.

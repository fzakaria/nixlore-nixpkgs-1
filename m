From: "runeksvendsen" <runeksvendsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Libsystem: remove broken `postFetch` step in `darling.src`
Date: Fri, 29 Mar 2024 11:37:51 +0000
Message-ID: <299969.c2027120248@nixpkgs.nixlore.dev>
In-Reply-To: <299969@nixpkgs.nixlore.dev>
References: <299969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299969#issuecomment-2027120248
X-GitHub-Login: runeksvendsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > the tarball referenced by darling.src no longer contains both `src/opendirectory` and `src/OpenDirectory`
> 
> Are you sure?



> > the tarball referenced by darling.src no longer contains both `src/opendirectory` and `src/OpenDirectory`
> 
> Are you sure?

Oops, you're right. They both exist. However it's not an issue because `darling.src` is inlined into `Libsystem` and `Libsystem` neither uses `src/OpenDirectory` nor its lowercase counterpart. However, I don't mind keeping the `postFetch` step and replacing `$downloadedFile` with `$renamed` if you prefer this. **EDIT: I pushed a commit that makes this change**

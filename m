From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] langchain{-community,core,text-splitters}: update
Date: Fri, 06 Sep 2024 21:38:53 +0000
Message-ID: <340049.c2334845452@nixpkgs.nixlore.dev>
In-Reply-To: <340049@nixpkgs.nixlore.dev>
References: <340049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340049#issuecomment-2334845452
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, I merged both PRs into this one and bumped `langgraph` to 2.19. However, it complained about not being able to import `psycopg_pool`, so I added `psycopg.pool` to the dependencies. However, now many tests fail with:
> 
> ```
> psycopg.errors.InsufficientPrivilege: permission denied to create database
> ```

As far as I can tell, that would have to be reworked into a passthrough test. Personally, I'd disable those tests for now.

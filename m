From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: enable tests on darwin
Date: Mon, 10 Jun 2024 05:40:50 +0000
Message-ID: <318383.c2157311154@nixpkgs.nixlore.dev>
In-Reply-To: <318383@nixpkgs.nixlore.dev>
References: <318383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318383#issuecomment-2157311154
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried this a few days ago, and one big problem is System Integrity Protection. Having this enabled will reset `DYDL_LIBRARY_PATH`, which is required while running the tests. Also see the [upstream discussion](https://www.postgresql.org/message-id/flat/CA%2BTgmoYGi5oR8Rvb2-SY1_WEjd76H5gCqSukxFQ66qR7MewWAQ%40mail.gmail.com).
> 
> One thing to work around that would be to move the tests to the install check phase, i.e.
> 
> ```nix
> doCheck = false;
> doInstallCheck = true;
> installCheckTarget = "check";
> ```
> 
> I have not succeeded with that though. So before tests can be enabled for darwin, this needs to be sorted out, too.

@wolfgangwalther hey, thank you for response.

With a change to sandbox ( PR in description ) postgresql  with `doCheck = true;` builds fine ( although I didn't check if it ran tests )


```
 nix-info -m
warning: unknown setting 'upgrade-nix-store-path-url'
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `yes`
warning: unknown setting 'upgrade-nix-store-path-url'
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/cy8fiajvwb80m83zxz300hwfjl0g8rna-source`

```

is System Integrity Protection not enabled in my set up ? How do I check ? ( i am not a mac guy )

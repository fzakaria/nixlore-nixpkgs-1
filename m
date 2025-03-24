From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlTestHook: add sandbox profile for Darwin
Date: Mon, 24 Mar 2025 19:38:31 +0000
Message-ID: <383377.c2749211372@nixpkgs.nixlore.dev>
In-Reply-To: <383377@nixpkgs.nixlore.dev>
References: <383377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383377#issuecomment-2749211372
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Converted to draft, because currently the check phase for PostgreSQL is disabled on master and I'd like to mark the postgresqlTestHook as broken for darwin, too. See #392430. Even though newer nix versions support IPC in the sandbox, they still don't clean up properly, so it still leads to build failures eventually.

Now I wonder: If this bug is fixed in Nix at some point and those segments are cleaned up - should we then change the sandbox profile as suggested here? I don't think so, because that would not give us the proper IPC object cleanup. Thus, I'd rather have this fail *before* those segments are created on older nix versions.

We could still do the second and third commit here. WDYT @tie?

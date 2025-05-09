From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgrest: 12.2.12 -> 13.0.0
Date: Fri, 09 May 2025 07:32:06 +0000
Message-ID: <405494.c2865465987@nixpkgs.nixlore.dev>
In-Reply-To: <405494@nixpkgs.nixlore.dev>
References: <405494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405494#issuecomment-2865465987
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Drop [Runtime Configuration](https://docs.postgrest.org/en/v12/references/admin_server.html#runtime-configuration) endpoint of admin server by @steve-chavez in https://github.com/PostgREST/postgrest/issues/3956
>   The endpoint was at risk of being left unprotected when exposing it.

If you've set up things wrong, you might be exposing a `/config` endpoint which exposes secrets. But the fix is simple - set it up correctly and don't expose the admin server. v13 doesn't have this endpoint anymore.

Edit: Also, the NixOS module prevents you from doing that accidentally.

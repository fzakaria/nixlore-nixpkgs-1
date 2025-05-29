From: "jmoggr" <jmoggr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {,nixos/}pocket-id: 0.53.0 -> 1.1.0
Date: Thu, 29 May 2025 18:32:53 +0000
Message-ID: <411229.c2920240021@nixpkgs.nixlore.dev>
In-Reply-To: <411229@nixpkgs.nixlore.dev>
References: <411229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411229#issuecomment-2920240021
X-GitHub-Login: jmoggr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got this working as a first time user of pocket-id, however I was unable to add passkeys when accessing the app through `http://localhost:1411/login/setup` as documented at the bottom of the [pocket-id installation instructions](https://pocket-id.org/docs/setup/installation). I was able to add passkeys after setting up a reverse proxy with https and setting `APP_URL` and `TRUST_PROXY`

These are the backend logs from the failed attempt:
```
[GIN] 2025/05/29 - 14:14:31 | 200 |      23.735µs |       127.0.0.1 | GET      "/login/setup"
[GIN] 2025/05/29 - 14:14:31 | 200 |      44.764µs |       127.0.0.1 | GET      "/login/setup"
[GIN] 2025/05/29 - 14:14:32 | 200 |      43.483µs |       127.0.0.1 | GET      "/api/application-configuration"
[GIN] 2025/05/29 - 14:14:32 | 200 |      63.841µs |       127.0.0.1 | GET      "/api/application-configuration"
[GIN] 2025/05/29 - 14:14:32 | 200 |     665.108µs |       127.0.0.1 | GET      "/api/users/me"
[GIN] 2025/05/29 - 14:14:32 | 200 |     677.211µs |       127.0.0.1 | GET      "/api/users/me"
[GIN] 2025/05/29 - 14:14:32 | 200 |      29.265µs |       127.0.0.1 | GET      "/api/application-configuration"
[GIN] 2025/05/29 - 14:14:32 | 200 |      45.195µs |       127.0.0.1 | GET      "/api/application-configuration"
[GIN] 2025/05/29 - 14:14:32 | 200 |     556.784µs |       127.0.0.1 | GET      "/api/users/me"
[GIN] 2025/05/29 - 14:14:32 | 200 |     566.151µs |       127.0.0.1 | GET      "/api/users/me"
[GIN] 2025/05/29 - 14:14:32 | 200 |      44.023µs |       127.0.0.1 | GET      "/api/application-configuration"
[GIN] 2025/05/29 - 14:14:32 | 200 |      62.038µs |       127.0.0.1 | GET      "/api/application-configuration"
[GIN] 2025/05/29 - 14:14:32 | 200 |     562.734µs |       127.0.0.1 | GET      "/api/users/me"
[GIN] 2025/05/29 - 14:14:32 | 200 |      576.38µs |       127.0.0.1 | GET      "/api/users/me"
[GIN] 2025/05/29 - 14:14:32 | 200 |       544.6µs |       127.0.0.1 | GET      "/api/users/me"
[GIN] 2025/05/29 - 14:14:32 | 200 |     558.125µs |       127.0.0.1 | GET      "/api/users/me"
[GIN] 2025/05/29 - 14:14:32 | 200 |      359.73µs |       127.0.0.1 | GET      "/api/webauthn/credentials"
[GIN] 2025/05/29 - 14:14:32 | 200 |     373.066µs |       127.0.0.1 | GET      "/api/webauthn/credentials"
[GIN] 2025/05/29 - 14:14:33 | 200 |     2.50568ms |       127.0.0.1 | GET      "/api/webauthn/register/start"
[GIN] 2025/05/29 - 14:14:33 | 200 |    2.523673ms |       127.0.0.1 | GET      "/api/webauthn/register/start"
[GIN] 2025/05/29 - 14:14:38 | 500 |     580.288µs |       127.0.0.1 | POST     "/api/webauthn/register/finish"
Error #01: Error validating origin
[GIN] 2025/05/29 - 14:14:38 | 500 |     595.156µs |       127.0.0.1 | POST     "/api/webauthn/register/finish"
Error #01: Error validating origin
```

I'm not sure if this is a problem of the docs, the nix package/server, or the pocket-id program. 

Edit: I'm not sure if this problem was pre-existing, but I'm happy to dig into that if it's relevant.

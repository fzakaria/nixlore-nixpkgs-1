From: "MoltenMonster" <MoltenMonster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/linkwarden: init module, linkwarden: init at 2.13.0
Date: Thu, 13 Nov 2025 21:56:10 +0000
Message-ID: <347353.c3529872458@nixpkgs.nixlore.dev>
In-Reply-To: <347353@nixpkgs.nixlore.dev>
References: <347353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347353#issuecomment-3529872458
X-GitHub-Login: MoltenMonster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  services.linkwarden = {
    enable = true;
    secretFiles.NEXTAUTH_SECRET = config.sops.secrets."NEXTAUTH_SECRET".path;
    enableRegistration = true;
  };
```

```
Nov 13 16:27:03 NixOS-Desktop rim9yzv14d350pzikl5spbzk8hpg5qch-linkwarden-env[2665]:   code: 'NO_SECRET'
Nov 13 16:27:03 NixOS-Desktop rim9yzv14d350pzikl5spbzk8hpg5qch-linkwarden-env[2665]:     at async auth (/nix/store/55w3iicdp2nnzjkz7q2s9svsrf9jk58s-linkwarden-2.13.1/share/linkwarden/apps/web/.next/server/pages/api/v1/auth/[...nextauth].js:1735:12) {
Nov 13 16:27:03 NixOS-Desktop rim9yzv14d350pzikl5spbzk8hpg5qch-linkwarden-env[2665]:     at async NextAuthApiHandler (/nix/store/55w3iicdp2nnzjkz7q2s9svsrf9jk58s-linkwarden-2.13.1/share/linkwarden/node_modules/next-auth/next/index.js:22:19)
Nov 13 16:27:03 NixOS-Desktop rim9yzv14d350pzikl5spbzk8hpg5qch-linkwarden-env[2665]:     at process.processTicksAndRejections (node:internal/process/task_queues:105:5)
Nov 13 16:27:03 NixOS-Desktop rim9yzv14d350pzikl5spbzk8hpg5qch-linkwarden-env[2665]:     at AuthHandler (/nix/store/55w3iicdp2nnzjkz7q2s9svsrf9jk58s-linkwarden-2.13.1/share/linkwarden/node_modules/next-auth/core/index.js:77:52)
Nov 13 16:27:03 NixOS-Desktop rim9yzv14d350pzikl5spbzk8hpg5qch-linkwarden-env[2665]:     at assertConfig (/nix/store/55w3iicdp2nnzjkz7q2s9svsrf9jk58s-linkwarden-2.13.1/share/linkwarden/node_modules/next-auth/core/lib/assert.js:42:12)
Nov 13 16:27:03 NixOS-Desktop rim9yzv14d350pzikl5spbzk8hpg5qch-linkwarden-env[2665]: https://next-auth.js.org/errors#no_secret Please define a `secret` in production. MissingSecret [MissingSecretError]: Please define a `secret` in production.
```

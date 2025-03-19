From: "tvandera" <tvandera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting "local_lock" on NFS mounts doesn't work
Date: Wed, 19 Mar 2025 08:54:58 +0000
Message-ID: <290332.c2735783312@nixpkgs.nixlore.dev>
In-Reply-To: <290332@nixpkgs.nixlore.dev>
References: <290332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290332#issuecomment-2735783312
X-GitHub-Login: tvandera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `local_lock` option is an option of NFSv3, it no longer exists in NFSv4. See `man 5 nfs`.

My kernel messages (dmesg) are telling me:
```
[1186107.684072] nfs: Bad value for 'local_lock'
```

What are the recommended options for mounting the /nix store over NFS?

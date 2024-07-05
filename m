From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Paperless document_exporter failing because of `read-only file system`
Date: Fri, 05 Jul 2024 10:30:44 +0000
Message-ID: <323602.c2210630233@nixpkgs.nixlore.dev>
In-Reply-To: <323602@nixpkgs.nixlore.dev>
References: <323602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323602#issuecomment-2210630233
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`borgbackup-job-paperless.service`  sets `ProtectSystem = strict`, so `/var` is read-only.
Try adding this to your config:
```nix
services.borgbackup.jobs = {
  paperless = {
    readWritePaths = [ config.services.paperless.dataDir ];
    # ...
  };
};
```

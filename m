From: "happyalu" <happyalu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.mattermost.plugins doesn't install the plugins?
Date: Sun, 23 Jun 2024 12:16:48 +0000
Message-ID: <321536.c2184966121@nixpkgs.nixlore.dev>
In-Reply-To: <321536@nixpkgs.nixlore.dev>
References: <321536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321536#issuecomment-2184966121
X-GitHub-Login: happyalu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That was it. I had to add this to make it work. Thanks for your help, @numinit 
```
 systemd.services.mattermost.serviceConfig.ExecStartPre = lib.mkAfter [
    "${pkgs.awscli}/bin/aws s3 sync --delete ${config.services.mattermost.statePath}/data/plugins/ s3://MY_S3_BUCKET/plugins/"
  ];
```

I'll close the issue now.

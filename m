From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GitLab test reliably hangs with erofs-utils 1.8.1
Date: Mon, 19 Aug 2024 14:17:22 +0000
Message-ID: <335611.c2296692836@nixpkgs.nixlore.dev>
In-Reply-To: <335611@nixpkgs.nixlore.dev>
References: <335611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335611#issuecomment-2296692836
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't pinpointed what is to blame, but it appears the way `mkfs.erofs` prints progress may have changed between 1.7.1 and 1.8.1, which is causing the issues. When telling the tooling to not print any progress, image creation occurs much more quickly (though still quite slow as the machine closures with gitlab are large). I assume it's something on our side that's to blame since I don't actually see the progress being printed during the timeouts, so I assume something is eating the output.

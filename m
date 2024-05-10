From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] netdata: 1.44.3 -> 1.45.3
Date: Fri, 10 May 2024 14:23:32 +0000
Message-ID: <298641.c2104702232@nixpkgs.nixlore.dev>
In-Reply-To: <298641@nixpkgs.nixlore.dev>
References: <298641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298641#issuecomment-2104702232
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rhoriguchi I think this code causes the issue: 
https://github.com/netdata/netdata/blob/d42b9c6d64be80ec77472e40276ab2f590374fa0/src/go/collectors/go.d.plugin/cmd/godplugin/main.go#L48-L56 and/or
https://github.com/netdata/netdata/blob/d42b9c6d64be80ec77472e40276ab2f590374fa0/src/go/collectors/go.d.plugin/cmd/godplugin/main.go#L73-L81

We could patch those to use an absolute path, but I don't know what consequences it might lead to.
In the meantime, you could try running the collector with `-c /etc/netdata/conf.d/`

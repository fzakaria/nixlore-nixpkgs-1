From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Forgejo: Can't use SECRET_URIs
Date: Mon, 23 Oct 2023 11:52:15 +0000
Message-ID: <262802.c1775025245@nixpkgs.nixlore.dev>
In-Reply-To: <262802@nixpkgs.nixlore.dev>
References: <262802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262802#issuecomment-1775025245
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, good point about being able to use the `*_URI` variants of secret options, after https://github.com/go-gitea/gitea/issues/25034

As you already noted,this may be at odds with the "write to app.ini" behavior, that gitea displays. About that:
- we may actually want to look at accomodating that behavior, instead of trying to avoid: https://github.com/go-gitea/gitea/issues/25377#issuecomment-1609757289
  But would be good to get confirmation from upstream first.
- that behavior may still cause secret leakage, even if using file based secrets: https://github.com/go-gitea/gitea/issues/19856#issuecomment-1595701236

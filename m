From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git-credential-manager fails with on runtime with "You must install .NET to run this application."
Date: Fri, 22 Mar 2024 17:00:18 +0000
Message-ID: <298080.c2015519473@nixpkgs.nixlore.dev>
In-Reply-To: <298080@nixpkgs.nixlore.dev>
References: <298080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298080#issuecomment-2015519473
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, the problem was that 

`git-credential-manager configure` would put the path to the "un-wrapped" executable:

```
credential.helper=/nix/store/f1r9gqqwjzirybqdx4msimc210p94z32-git-credential-manager-2.4.1/lib/git-credential-manager/git-credential-manager
```

changing this to the wrapped version fixed it

From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 24.05 creates a new letsencrypt account and breaks CAA
Date: Mon, 03 Jun 2024 08:25:41 +0000
Message-ID: <316608.c2144587825@nixpkgs.nixlore.dev>
In-Reply-To: <316608@nixpkgs.nixlore.dev>
References: <316608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316608#issuecomment-2144587825
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could create a patch that migrates the directory like @stephank proposes.  Suggestion in the NixOS ACME/LetsEncrypt channel was similar. Something along the lines of:

```
if [ -d $oldHash ]; then 
  if [ ! -d $newHash ]; then
   mv $oldHash $newHash
  else
   echo "You are dedge please fix"
   exit 1
  fi
fi
```

In any case we still should also add a note to the release notes as this migration doesn't help people who have already upgraded.

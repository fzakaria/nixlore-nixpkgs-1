From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/phpfpm: quote string config values
Date: Tue, 05 May 2026 12:27:10 +0000
Message-ID: <310616.c4379187692@nixpkgs.nixlore.dev>
In-Reply-To: <310616@nixpkgs.nixlore.dev>
References: <310616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310616#issuecomment-4379187692
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any reason for this to not be merged other than the merge conflict?

I have opened a [similar PR](https://github.com/NixOS/nixpkgs/pull/516530) yesterday, but only now found this one.
Tbh I do prefer this PR's approach.

@arcnmx Are you still interested in this PR? Otherwise I can incorporate these changes into mine so we can finally get this fixed.

Also, I figured out we can escape new lines with the following:
```
env[test1] = "Lorem \"ipsum\"" PHP_EOL "test"
```

Unclear if there is a better way, I tried just putting a literal newline inside the quotes, but php-fpm fails to parse that.

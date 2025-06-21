From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podget: init at 1.0.0
Date: Sat, 21 Jun 2025 16:13:44 +0000
Message-ID: <418219.c2993654950@nixpkgs.nixlore.dev>
In-Reply-To: <418219@nixpkgs.nixlore.dev>
References: <418219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418219#issuecomment-2993654950
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@9R I was sure I recognized this, but it took me a while to find the thread: 
- https://github.com/oils-for-unix/oils/issues/606

The immediate problem is that the oil/osh resholve currently depends on can't parse a regex with a space in it, and the generally-recommended immediate workaround is to extract the pattern into a variable. (I'm hedging a little. You might also be able to fix it by quoting it. I don't recall.)

I think this is enough to unblock you: https://github.com/abathur/nixpkgs/commit/3514558f654f3721d2f907edc8eacaa254bbc994

Fair warning that this is a fairly large script and resholve is picky (to flush out dynamic behavior common in shell), so you may still reach an impasse (and you may hate me a little by then...).

Since I ran this already to confirm, I can give you a head start on the first thing it'll nag about:
```
[resholve context] /nix/store/jjsg7sz9lh9fx4nlgxm7z09jrh5fw5j2-resholve-0.10.5/bin/resholve --overwrite bin/podget
      source "${DIR_CONFIG}"/"${CONFIG_CORE}"
             ^
/nix/store/zz0jwyp9vc5bwwqnzsg4f8l3jyri7ixw-podget-1.0.0/bin/podget:3776: Can't resolve dynamic argument in 'source'
```

So, podget tries to source some other script based on two variables, and you'll need to decide whether the right thing to do is to "fix" these by nailing them down to store paths, or to tell resholve to "keep" them if this is supposed to be dynamic behavior under the end-user's control.

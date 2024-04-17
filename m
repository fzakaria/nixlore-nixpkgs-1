From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grocy: 4.0.3 -> 4.2.0, build from sources
Date: Wed, 17 Apr 2024 09:24:48 +0000
Message-ID: <296686.r2005330511@nixpkgs.nixlore.dev>
In-Reply-To: <296686@nixpkgs.nixlore.dev>
References: <296686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296686#pullrequestreview-2005330511
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done the same tests as before, things seems to (still) work fine.

I have, however, noticed that on `nginx` logs, it is complaining about the `data/viewcache` directory not existing.

```
machine # [   89.918347] nginx[799]: 2024/04/17 07:59:30 [error] 799#799: *31 FastCGI sent in stderr: "PHP message: PHP Warning:  Base directory /nix/store/50q0mswdxi6lg412rr2da5i19yvkrys5-grocy-4.2.0/public/../data/viewcache does not exist,
machine # [   89.921235] nginx[799]:                     please create or change using %Cache.SerializerPath in /nix/store/50q0mswdxi6lg412rr2da5i19yvkrys5-grocy-4.2.0/packages/ezyang/htmlpurifier/library/HTMLPurifier/DefinitionCache/Serializer.php on line 232; PHP message: PHP Warning:  Base directory /nix/store/50q0mswdxi6lg412rr2da5i19yvkrys5-grocy-4.2.0/public/../data/viewcache does not exist,
```

I've tried to see if this was present in the version in `master`, and it seems like the directory exists but (obviously) it is not writable:

```
machine # [ 3998.407026] nginx[800]: 2024/04/17 09:19:58 [error] 800#800: *7 FastCGI sent in stderr: "PHP message: PHP Warning:  Directory /nix/store/mmdcj83if1qnhj4j6qj7vlag0mg7psgm-grocy-4.0.3/public/../data/viewcache not writable, please chmod to 777 in /nix/store/mmdcj83if1qnhj4j6qj7vlag0mg7psgm-grocy-4.0.3/packages/ezyang/htmlpurifier/library/HTMLPurifier/DefinitionCache/Serializer.php on line 294; PHP message: PHP Warning:  Directory /nix/store/mmdcj83if1qnhj4j6qj7vlag0mg7psgm-grocy-4.0.3/public/../data/viewcache not writable, please chmod to 777 in /nix/store/mmdcj83if1qnhj4j6qj7vlag0mg7psgm-grocy-4.0.3/packages/ezyang/htmlpurifier/library/HTMLPurifier/DefinitionCache/Serializer.php on line 294; PHP message: PHP Warning:  Directory /nix/store/mmdcj83if1qnhj4j6qj7vlag0mg7psgm-grocy-4.0.3/public/../data/viewcache not writable, please chmod to 777 in /nix/store/mmdcj83if1qnhj4j6qj7vlag0mg7psgm-grocy-4.0.3/packages/ezyang/htmlpurifier/library/HTMLPurifier/DefinitionCache/Serializer.php on line 294" while reading response header from upstream, client: 10.0.2.2, server: localhost, request: "PUT /api/user/settings/datatables_state_stock-overview-table HTTP/1.1", upstream: "fastcgi://unix:/run/phpfpm/grocy.sock:", host: "localhost:8080", referrer: "http://localhost:8080/stockoverview"
```

I wouldn't call it a regression since it was not working before either, but it would be nice to fix it either way (I'm guessing it might require patching?)

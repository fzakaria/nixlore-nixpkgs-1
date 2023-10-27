From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: port catch-conflicts to importlib.metadata
Date: Fri, 27 Oct 2023 16:28:19 +0000
Message-ID: <262548.c1783192265@nixpkgs.nixlore.dev>
In-Reply-To: <262548@nixpkgs.nixlore.dev>
References: <262548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262548#issuecomment-1783192265
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, cleaned up a bit more and now looks like this.

```
django-phonenumber-field> pythonCatchConflictsPhase
django-phonenumber-field> Found duplicated packages in closure for dependency 'django': 
django-phonenumber-field> 	django 4.2.6 (/nix/store/vxl39r3bh0ljqs2agskkvgyc1vrxixn2-python3.11-Django-4.2.6/lib/python3.11/site-packages/Django-4.2.6.dist-info)
django-phonenumber-field> 	django 3.2.22 (/nix/store/zlkyjpfdnhhgs8g1iz5f94l5dj0wgmwi-python3.11-django-3.2.22/lib/python3.11/site-packages/Django-3.2.22.dist-info)
django-phonenumber-field> 
django-phonenumber-field> Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.
```

The eval failure is unrelated.

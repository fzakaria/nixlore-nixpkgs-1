From: "LukaDeka" <LukaDeka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: seaf-server installing unstable branch fails (Unsupported upgrade)
Date: Fri, 22 Nov 2024 12:36:04 +0000
Message-ID: <352657.c2493662546@nixpkgs.nixlore.dev>
In-Reply-To: <352657@nixpkgs.nixlore.dev>
References: <352657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352657#issuecomment-2493662546
X-GitHub-Login: LukaDeka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your feedback, but I'm unable to log in with my admin credentials declared in `packages/seafile.nix`:
```nix
    adminEmail = email;
    initialAdminPassword = "password";
 ```
I get "Incorrect email or password" every time.

This is the output of `journalctl -f`, every time I try to login and it fails:
```
Nov 22 13:27:17 berlin gunicorn[268590]: /nix/store/w2zi0i65bc64rh3kqnnnlglh070pnbr3-seahub-11.0.12/seahub/views/file.py:2039: SyntaxWarning: invalid escape sequence '\('
Nov 22 13:27:17 berlin gunicorn[268590]:   image_file_name = image_file_name.replace('(', '\(')
Nov 22 13:27:17 berlin gunicorn[268590]: /nix/store/w2zi0i65bc64rh3kqnnnlglh070pnbr3-seahub-11.0.12/seahub/views/file.py:2040: SyntaxWarning: invalid escape sequence '\)'
Nov 22 13:27:17 berlin gunicorn[268590]:   image_file_name = image_file_name.replace(')', '\)')
Nov 22 13:27:17 berlin gunicorn[268590]: /nix/store/w2zi0i65bc64rh3kqnnnlglh070pnbr3-seahub-11.0.12/seahub/views/file.py:2043: SyntaxWarning: invalid escape sequence '\?'
Nov 22 13:27:17 berlin gunicorn[268590]:   p = re.compile('(%s)/lib/(%s)/file(.*?)%s\?raw=1' % (serviceURL, repo_id, encoded_image_file_name))
Nov 22 13:27:17 berlin gunicorn[268590]: /nix/store/w2zi0i65bc64rh3kqnnnlglh070pnbr3-seahub-11.0.12/seahub/wiki/utils.py:62: SyntaxWarning: invalid escape sequence '\w'
Nov 22 13:27:17 berlin gunicorn[268590]:   return True if re.match('^[\w\s-]+$', name, re.U) else False
Nov 22 13:27:17 berlin gunicorn[268590]: /nix/store/w2zi0i65bc64rh3kqnnnlglh070pnbr3-seahub-11.0.12/seahub/utils/slugify/__init__.py:23: SyntaxWarning: invalid escape sequence '\s'
Nov 22 13:27:17 berlin gunicorn[268590]:   new = re.sub('[-\s]+', '-', new)
Nov 22 13:27:18 berlin gunicorn[268590]: /nix/store/w2zi0i65bc64rh3kqnnnlglh070pnbr3-seahub-11.0.12/seahub/api2/endpoints/file_tag.py:226: SyntaxWarning: invalid escape sequence '\.'
Nov 22 13:27:18 berlin gunicorn[268590]:   return True if re.match('^[\.\w-]+$', tagname, re.U) else False
Nov 22 13:27:18 berlin gunicorn[268590]: /nix/store/w2zi0i65bc64rh3kqnnnlglh070pnbr3-seahub-11.0.12/seahub/api2/endpoints/revision_tag.py:67: SyntaxWarning: invalid escape sequence '\.'
Nov 22 13:27:18 berlin gunicorn[268590]:   return True if re.match('^[\.\w-]+$', tagname, re.U) else False
Nov 22 13:27:18 berlin gunicorn[268590]: /nix/store/w2zi0i65bc64rh3kqnnnlglh070pnbr3-seahub-11.0.12/thirdpart/registration/views.py:21: SyntaxWarning: invalid escape sequence '\*'
Nov 22 13:27:18 berlin gunicorn[268590]:   """
Nov 22 13:27:18 berlin gunicorn[268590]: /nix/store/w2zi0i65bc64rh3kqnnnlglh070pnbr3-seahub-11.0.12/seahub/avatar/urls.py:8: SyntaxWarning: invalid escape sequence '\d'
Nov 22 13:27:18 berlin gunicorn[268590]:   re_path('^render_primary/(?P<user>[^/]+)/(?P<size>[\d]+)/$', render_primary, name='avatar_render_primary'),
```
Something Is most likely broken here, right? Or am I missing a configuration step...

I copied your configuration and adjusted it here:
> https://github.com/LukaDeka/NixOS/blob/main/packages/seafile.nix

Thanks for your feedback!

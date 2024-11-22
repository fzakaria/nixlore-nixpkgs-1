From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add locations."name".uwsgiPass option and use it
Date: Fri, 22 Nov 2024 15:55:34 +0000
Message-ID: <346776.r2454860802@nixpkgs.nixlore.dev>
In-Reply-To: <346776@nixpkgs.nixlore.dev>
References: <346776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346776#pullrequestreview-2454860802
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Did you also test the combination with `recommendedUwsgiSettings`?
Because if I do so for mailman, I get

```
machine # [   53.922668] env[1344]: Traceback (most recent call last):
machine # [   53.923586] env[1344]:   File "/nix/store/p08j09lli1w0y8gk7j5mzvxd1m5v9nwj-python3-3.11.9-env/lib/python3.11/site-packages/django/core/handlers/wsgi.py", line 123, in __call__
machine # [   53.925868] env[1344]:     request = self.request_class(environ)
machine # [   53.926829] env[1344]:               ^^^^^^^^^^^^^^^^^^^^^^^^^^^
machine # [   53.927734] env[1344]:   File "/nix/store/p08j09lli1w0y8gk7j5mzvxd1m5v9nwj-python3-3.11.9-env/lib/python3.11/site-packages/django/core/handlers/wsgi.py", line 71, in __init__
machine # [   53.929852] env[1344]:     self.method = environ["REQUEST_METHOD"].upper()
machine # [   53.930968] env[1344]:                   ~~~~~~~^^^^^^^^^^^^^^^^^^
machine # curl: (22) T[   53.933110] env[1344]: KeyError: 'REQUEST_METHOD'
```

By adding all uwsgi params by hand with

```
uwsgi_param  QUERY_STRING       $query_string;
uwsgi_param  REQUEST_METHOD     $request_method;
uwsgi_param  CONTENT_TYPE       $content_type;
uwsgi_param  CONTENT_LENGTH     $content_length;

uwsgi_param  REQUEST_URI        $request_uri;
uwsgi_param  PATH_INFO          $document_uri;
uwsgi_param  DOCUMENT_ROOT      $document_root;
uwsgi_param  SERVER_PROTOCOL    $server_protocol;
uwsgi_param  REQUEST_SCHEME     $scheme;
uwsgi_param  HTTPS              $https if_not_empty;

uwsgi_param  REMOTE_ADDR        $remote_addr;
uwsgi_param  REMOTE_PORT        $remote_port;
uwsgi_param  SERVER_PORT        $server_port;
uwsgi_param  SERVER_NAME        $server_name;
```

I fixed the problem (REQUEST_METHOD wasn't alone, I triggered a redirect loop then on a curl against `localhost`).

So apparently nginx somewhere sets those defaults and our declaration discards these settings?

I think this also means that the global `recommendedUwsgiSettings` isn't really functional since it gets overwritten by whatever level sets the uwsgi params I shared above.

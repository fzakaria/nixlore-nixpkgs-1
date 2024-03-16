From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] pretix: init at 2024.2.0
Date: Sat, 16 Mar 2024 00:33:56 +0000
Message-ID: <296180.c2000796858@nixpkgs.nixlore.dev>
In-Reply-To: <296180@nixpkgs.nixlore.dev>
References: <296180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296180#issuecomment-2000796858
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some plugins ship static resources, that need to be picked up by `collectstatic`. This should happen during the pretix build, so plugins are currently being propagated into the pretix build. Unfortunatly that does not seem to be sufficient.
```pytb
ERROR 2024-03-16 00:17:46,096 django.request log Internal Server Error: /control/event/foo/77lm8/pages/
Traceback (most recent call last):
  File "/nix/store/0w3hgdxmfrvmcv1zg4b30gfcq2lf452j-python3-3.11.8-env/lib/python3.11/site-packages/django/core/handlers/exception.py", line 55, in inner
    response = get_response(request)
               ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0w3hgdxmfrvmcv1zg4b30gfcq2lf452j-python3-3.11.8-env/lib/python3.11/site-packages/django/core/handlers/base.py", line 220, in _get_response
    response = response.render()
               ^^^^^^^^^^^^^^^^^
  File "/nix/store/0w3hgdxmfrvmcv1zg4b30gfcq2lf452j-python3-3.11.8-env/lib/python3.11/site-packages/django/template/response.py", line 114, in render
    self.content = self.rendered_content
                   ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0w3hgdxmfrvmcv1zg4b30gfcq2lf452j-python3-3.11.8-env/lib/python3.11/site-packages/django/template/response.py", line 92, in rendered_content
    return template.render(context, self._request)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0w3hgdxmfrvmcv1zg4b30gfcq2lf452j-python3-3.11.8-env/lib/python3.11/site-packages/django/template/backends/django.py", line 61, in render
    return self.template.render(context)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0w3hgdxmfrvmcv1zg4b30gfcq2lf452j-python3-3.11.8-env/lib/python3.11/site-packages/django/template/base.py", line 173, in render
    with context.bind_template(self):
  File "/nix/store/xyzvnwgbzxin3ks0qnb8w6c3xqsifalh-python3-3.11.8/lib/python3.11/contextlib.py", line 137, in __enter__
    return next(self.gen)
           ^^^^^^^^^^^^^^
  File "/nix/store/0w3hgdxmfrvmcv1zg4b30gfcq2lf452j-python3-3.11.8-env/lib/python3.11/site-packages/django/template/context.py", line 254, in bind_template
    updates.update(processor(self.request))
                   ^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0w3hgdxmfrvmcv1zg4b30gfcq2lf452j-python3-3.11.8-env/lib/python3.11/site-packages/pretix/control/context.py", line 64, in contextprocessor
    request._pretix_control_default_context = _default_context(request)
                                              ^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0w3hgdxmfrvmcv1zg4b30gfcq2lf452j-python3-3.11.8-env/lib/python3.11/site-packages/pretix/control/context.py", line 84, in _default_context
    for receiver, response in html_head.send(request.event, request=request):
                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0w3hgdxmfrvmcv1zg4b30gfcq2lf452j-python3-3.11.8-env/lib/python3.11/site-packages/pretix/base/signals.py", line 108, in send
    response = receiver(signal=self, sender=sender, **named)
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0w3hgdxmfrvmcv1zg4b30gfcq2lf452j-python3-3.11.8-env/lib/python3.11/site-packages/pretix_pages/signals.py", line 95, in html_head_control
    return template.render({})
           ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0w3hgdxmfrvmcv1zg4b30gfcq2lf452j-python3-3.11.8-env/lib/python3.11/site-packages/django/template/backends/django.py", line 61, in render
    return self.template.render(context)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0w3hgdxmfrvmcv1zg4b30gfcq2lf452j-python3-3.11.8-env/lib/python3.11/site-packages/django/template/base.py", line 175, in render
    return self._render(context)
           ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0w3hgdxmfrvmcv1zg4b30gfcq2lf452j-python3-3.11.8-env/lib/python3.11/site-packages/django/template/base.py", line 167, in _render
    return self.nodelist.render(context)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0w3hgdxmfrvmcv1zg4b30gfcq2lf452j-python3-3.11.8-env/lib/python3.11/site-packages/django/template/base.py", line 1005, in render
    return SafeString("".join([node.render_annotated(context) for node in self]))
                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0w3hgdxmfrvmcv1zg4b30gfcq2lf452j-python3-3.11.8-env/lib/python3.11/site-packages/django/template/base.py", line 1005, in <listcomp>
    return SafeString("".join([node.render_annotated(context) for node in self]))
                               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0w3hgdxmfrvmcv1zg4b30gfcq2lf452j-python3-3.11.8-env/lib/python3.11/site-packages/django/template/base.py", line 966, in render_annotated
    return self.render(context)
           ^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0w3hgdxmfrvmcv1zg4b30gfcq2lf452j-python3-3.11.8-env/lib/python3.11/site-packages/compressor/templatetags/compress.py", line 160, in render
    return self.render_compressed(
           ^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0w3hgdxmfrvmcv1zg4b30gfcq2lf452j-python3-3.11.8-env/lib/python3.11/site-packages/compressor/templatetags/compress.py", line 106, in render_compressed
    return self.render_offline(context)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0w3hgdxmfrvmcv1zg4b30gfcq2lf452j-python3-3.11.8-env/lib/python3.11/site-packages/compressor/templatetags/compress.py", line 71, in render_offline
    original_content = self.get_original_content(context)
                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0w3hgdxmfrvmcv1zg4b30gfcq2lf452j-python3-3.11.8-env/lib/python3.11/site-packages/compressor/templatetags/compress.py", line 146, in get_original_content
    return self.nodelist.render(context)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0w3hgdxmfrvmcv1zg4b30gfcq2lf452j-python3-3.11.8-env/lib/python3.11/site-packages/django/template/base.py", line 1005, in render
    return SafeString("".join([node.render_annotated(context) for node in self]))
                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0w3hgdxmfrvmcv1zg4b30gfcq2lf452j-python3-3.11.8-env/lib/python3.11/site-packages/django/template/base.py", line 1005, in <listcomp>
    return SafeString("".join([node.render_annotated(context) for node in self]))
                               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0w3hgdxmfrvmcv1zg4b30gfcq2lf452j-python3-3.11.8-env/lib/python3.11/site-packages/django/template/base.py", line 966, in render_annotated
    return self.render(context)
           ^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0w3hgdxmfrvmcv1zg4b30gfcq2lf452j-python3-3.11.8-env/lib/python3.11/site-packages/django/templatetags/static.py", line 116, in render
    url = self.url(context)
          ^^^^^^^^^^^^^^^^^
  File "/nix/store/0w3hgdxmfrvmcv1zg4b30gfcq2lf452j-python3-3.11.8-env/lib/python3.11/site-packages/django/templatetags/static.py", line 113, in url
    return self.handle_simple(path)
           ^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0w3hgdxmfrvmcv1zg4b30gfcq2lf452j-python3-3.11.8-env/lib/python3.11/site-packages/django/templatetags/static.py", line 129, in handle_simple
    return staticfiles_storage.url(path)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0w3hgdxmfrvmcv1zg4b30gfcq2lf452j-python3-3.11.8-env/lib/python3.11/site-packages/django/contrib/staticfiles/storage.py", line 203, in url
    return self._url(self.stored_name, name, force)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0w3hgdxmfrvmcv1zg4b30gfcq2lf452j-python3-3.11.8-env/lib/python3.11/site-packages/django/contrib/staticfiles/storage.py", line 182, in _url
    hashed_name = hashed_name_func(*args)
                  ^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0w3hgdxmfrvmcv1zg4b30gfcq2lf452j-python3-3.11.8-env/lib/python3.11/site-packages/django/contrib/staticfiles/storage.py", line 513, in stored_name
    raise ValueError(
ValueError: Missing staticfiles manifest entry for 'pretix_pages/quill/quill.snow.css'
```

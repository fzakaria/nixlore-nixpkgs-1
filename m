From: "davidsierradz" <davidsierradz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] private-gpt: init at 0.5.0
Date: Wed, 05 Jun 2024 19:43:29 +0000
Message-ID: <305586.c2150827836@nixpkgs.nixlore.dev>
In-Reply-To: <305586@nixpkgs.nixlore.dev>
References: <305586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305586#issuecomment-2150827836
X-GitHub-Login: davidsierradz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Couldn't make it work, with `services.private-gpt.enable = true;` and ollama server running (ollama version is 0.1.41), I'm getting the following error:

systemctl status private-gpt.service
```txt
private-gpt[3636]: 14:36:29.565 [INFO    ] private_gpt.settings.settings_loader - Starting application with profiles=['default', 'local']
private-gpt[3636]: Error in cpuinfo: failed to parse processor information from /proc/cpuinfo
private-gpt[3636]: 14:36:33.268 [INFO    ] private_gpt.components.llm.llm_component - Initializing the LLM in mode=ollama
private-gpt[3636]: 14:36:34.133 [INFO    ] private_gpt.components.embedding.embedding_component - Initializing the embedding model in mode=ollama
private-gpt[3636]: Traceback (most recent call last):
private-gpt[3636]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 798, in get
private-gpt[3636]:     return self._context[key]
private-gpt[3636]:            ~~~~~~~~~~~~~^^^^^
private-gpt[3636]: KeyError: <class 'private_gpt.ui.ui.PrivateGptUi'>
private-gpt[3636]: During handling of the above exception, another exception occurred:
private-gpt[3636]: Traceback (most recent call last):
private-gpt[3636]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 798, in get
private-gpt[3636]:     return self._context[key]
private-gpt[3636]:            ~~~~~~~~~~~~~^^^^^
private-gpt[3636]: KeyError: <class 'private_gpt.server.ingest.ingest_service.IngestService'>
private-gpt[3636]: During handling of the above exception, another exception occurred:
private-gpt[3636]: Traceback (most recent call last):
private-gpt[3636]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 798, in get
private-gpt[3636]:     return self._context[key]
private-gpt[3636]:            ~~~~~~~~~~~~~^^^^^
private-gpt[3636]: KeyError: <class 'private_gpt.components.embedding.embedding_component.EmbeddingComponent'>
private-gpt[3636]: During handling of the above exception, another exception occurred:
private-gpt[3636]: Traceback (most recent call last):
private-gpt[3636]:   File "/nix/store/vhqp00qxbbaq22aja41m8bgrlzjwfcak-python3.11-private-gpt-0.5.0/lib/python3.11/site-packages/private_gpt/components/embedding/embedding_component.py", line 62, in __init__
private-gpt[3636]:     from llama_index.embeddings.ollama import (  # type: ignore
private-gpt[3636]: ModuleNotFoundError: No module named 'llama_index.embeddings.ollama'
private-gpt[3636]: The above exception was the direct cause of the following exception:
private-gpt[3636]: Traceback (most recent call last):
private-gpt[3636]:   File "<frozen runpy>", line 198, in _run_module_as_main
private-gpt[3636]:   File "<frozen runpy>", line 88, in _run_code
private-gpt[3636]:   File "/nix/store/vhqp00qxbbaq22aja41m8bgrlzjwfcak-python3.11-private-gpt-0.5.0/lib/python3.11/site-packages/private_gpt/__main__.py", line 5, in <module>
private-gpt[3636]:     from private_gpt.main import app
private-gpt[3636]:   File "/nix/store/vhqp00qxbbaq22aja41m8bgrlzjwfcak-python3.11-private-gpt-0.5.0/lib/python3.11/site-packages/private_gpt/main.py", line 6, in <module>
private-gpt[3636]:     app = create_app(global_injector)
private-gpt[3636]:           ^^^^^^^^^^^^^^^^^^^^^^^^^^^
private-gpt[3636]:   File "/nix/store/vhqp00qxbbaq22aja41m8bgrlzjwfcak-python3.11-private-gpt-0.5.0/lib/python3.11/site-packages/private_gpt/launcher.py", line 63, in create_app
private-gpt[3636]:     ui = root_injector.get(PrivateGptUi)
private-gpt[3636]:          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
private-gpt[3636]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 91, in wrapper
private-gpt[3636]:     return function(*args, **kwargs)
private-gpt[3636]:            ^^^^^^^^^^^^^^^^^^^^^^^^^
private-gpt[3636]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 974, in get
private-gpt[3636]:     provider_instance = scope_instance.get(interface, binding.provider)
private-gpt[3636]:                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
private-gpt[3636]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 91, in wrapper
private-gpt[3636]:     return function(*args, **kwargs)
private-gpt[3636]:            ^^^^^^^^^^^^^^^^^^^^^^^^^
private-gpt[3636]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 800, in get
private-gpt[3636]:     instance = self._get_instance(key, provider, self.injector)
private-gpt[3636]:                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
private-gpt[3636]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 811, in _get_instance
private-gpt[3636]:     return provider.get(injector)
private-gpt[3636]:            ^^^^^^^^^^^^^^^^^^^^^^
private-gpt[3636]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 264, in get
private-gpt[3636]:     return injector.create_object(self._cls)
private-gpt[3636]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
private-gpt[3636]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 998, in create_object
private-gpt[3636]:     self.call_with_injection(init, self_=instance, kwargs=additional_kwargs)
private-gpt[3636]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 1031, in call_with_injection
private-gpt[3636]:     dependencies = self.args_to_inject(
private-gpt[3636]:                    ^^^^^^^^^^^^^^^^^^^^
private-gpt[3636]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 91, in wrapper
private-gpt[3636]:     return function(*args, **kwargs)
private-gpt[3636]:            ^^^^^^^^^^^^^^^^^^^^^^^^^
private-gpt[3636]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 1079, in args_to_inject
private-gpt[3636]:     instance: Any = self.get(interface)
private-gpt[3636]:                     ^^^^^^^^^^^^^^^^^^^
private-gpt[3636]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 91, in wrapper
private-gpt[3636]:     return function(*args, **kwargs)
private-gpt[3636]:            ^^^^^^^^^^^^^^^^^^^^^^^^^
private-gpt[3636]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 974, in get
private-gpt[3636]:     provider_instance = scope_instance.get(interface, binding.provider)
private-gpt[3636]:                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
private-gpt[3636]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 91, in wrapper
private-gpt[3636]:     return function(*args, **kwargs)
private-gpt[3636]:            ^^^^^^^^^^^^^^^^^^^^^^^^^
private-gpt[3636]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 800, in get
private-gpt[3636]:     instance = self._get_instance(key, provider, self.injector)
private-gpt[3636]:                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
private-gpt[3636]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 811, in _get_instance
private-gpt[3636]:     return provider.get(injector)
private-gpt[3636]:            ^^^^^^^^^^^^^^^^^^^^^^
private-gpt[3636]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 264, in get
private-gpt[3636]:     return injector.create_object(self._cls)
private-gpt[3636]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
private-gpt[3636]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 998, in create_object
private-gpt[3636]:     self.call_with_injection(init, self_=instance, kwargs=additional_kwargs)
private-gpt[3636]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 1031, in call_with_injection
private-gpt[3636]:     dependencies = self.args_to_inject(
private-gpt[3636]:                    ^^^^^^^^^^^^^^^^^^^^
private-gpt[3636]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 91, in wrapper
private-gpt[3636]:     return function(*args, **kwargs)
private-gpt[3636]:            ^^^^^^^^^^^^^^^^^^^^^^^^^
private-gpt[3636]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 1079, in args_to_inject
private-gpt[3636]:     instance: Any = self.get(interface)
private-gpt[3636]:                     ^^^^^^^^^^^^^^^^^^^
private-gpt[3636]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 91, in wrapper
private-gpt[3636]:     return function(*args, **kwargs)
private-gpt[3636]:            ^^^^^^^^^^^^^^^^^^^^^^^^^
private-gpt[3636]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 974, in get
private-gpt[3636]:     provider_instance = scope_instance.get(interface, binding.provider)
private-gpt[3636]:                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
private-gpt[3636]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 91, in wrapper
private-gpt[3636]:     return function(*args, **kwargs)
private-gpt[3636]:            ^^^^^^^^^^^^^^^^^^^^^^^^^
private-gpt[3636]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 800, in get
private-gpt[3636]:     instance = self._get_instance(key, provider, self.injector)
private-gpt[3636]:                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
private-gpt[3636]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 811, in _get_instance
private-gpt[3636]:     return provider.get(injector)
private-gpt[3636]:            ^^^^^^^^^^^^^^^^^^^^^^
private-gpt[3636]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 264, in get
private-gpt[3636]:     return injector.create_object(self._cls)
private-gpt[3636]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
private-gpt[3636]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 998, in create_object
private-gpt[3636]:     self.call_with_injection(init, self_=instance, kwargs=additional_kwargs)
private-gpt[3636]:   File "/nix/store/j1yamvi5g0x4wnm3p6jslg73nnpjll0v-python3.11-injector-0.21.0/lib/python3.11/site-packages/injector/__init__.py", line 1040, in call_with_injection
private-gpt[3636]:     return callable(*full_args, **dependencies)
private-gpt[3636]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
private-gpt[3636]:   File "/nix/store/vhqp00qxbbaq22aja41m8bgrlzjwfcak-python3.11-private-gpt-0.5.0/lib/python3.11/site-packages/private_gpt/components/embedding/embedding_component.py", line 66, in __init__
private-gpt[3636]:     raise ImportError(
private-gpt[3636]: ImportError: Local dependencies not found, install with `poetry install --extras embeddings-ollama`
systemd[1]: private-gpt.service: Main process exited, code=exited, status=1/FAILURE
systemd[1]: private-gpt.service: Failed with result 'exit-code'.
systemd[1]: private-gpt.service: Consumed 5.480s CPU time, no IP traffic.

```

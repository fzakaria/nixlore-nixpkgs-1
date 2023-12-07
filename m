From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] home-assistant: 2023.11.3 -> 2023.12.0
Date: Thu, 07 Dec 2023 14:25:02 +0000
Message-ID: <272576.c1845434596@nixpkgs.nixlore.dev>
In-Reply-To: <272576@nixpkgs.nixlore.dev>
References: <272576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272576#issuecomment-1845434596
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests are still failing, because they depend on matter_server now.
```
homeassistant> ________________ ERROR collecting tests/helpers/test_network.py ________________
homeassistant> ImportError while importing test module '/build/source/tests/helpers/test_network.py'.
homeassistant> Hint: make sure your test modules/packages have valid Python names.
homeassistant> Traceback:
homeassistant> /nix/store/qp5zys77biz7imbk6yy85q5pdv7qk84j-python3-3.11.6/lib/python3.11/importlib/__init__.py:126: in import_module
homeassistant>     return _bootstrap._gcd_import(name[level:], package, level)
homeassistant> tests/helpers/test_network.py:6: in <module>
homeassistant>     from homeassistant.components import cloud
homeassistant> homeassistant/components/cloud/__init__.py:12: in <module>
homeassistant>     from homeassistant.components import alexa, google_assistant
homeassistant> homeassistant/components/google_assistant/__init__.py:35: in <module>
homeassistant>     from .http import GoogleAssistantView, GoogleConfig
homeassistant> homeassistant/components/google_assistant/http.py:41: in <module>
homeassistant>     from .helpers import AbstractConfig
homeassistant> homeassistant/components/google_assistant/helpers.py:18: in <module>
homeassistant>     from homeassistant.components import matter, webhook
homeassistant> homeassistant/components/matter/__init__.py:8: in <module>
homeassistant>     from matter_server.client import MatterClient
homeassistant> E   ModuleNotFoundError: No module named 'matter_server'
```

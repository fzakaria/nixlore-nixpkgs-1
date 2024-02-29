From: "Alexis Ehret" <git@08a.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] etebase-server: add patch to support pydantic V2
Date: Thu, 29 Feb 2024 19:46:15 +0000
Message-ID: <292399.patch.86a3d36e08c3@nixpkgs.nixlore.dev>
In-Reply-To: <292399@nixpkgs.nixlore.dev>
References: <292399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292399/commits/86a3d36e08c34f8fa6ca8ab4c2aa28e72e16becd
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new version of fastapi required pydantic V2 which introduce a lot of
breaking changes. The patch modify all pydantic imports to use the old
API.

**It is a short term fix. A better solution is to downstream (to the
etebase repository) a patch that migrate from pydantic V1 to pydantic
V2.**
---
 pkgs/servers/etebase/default.nix    |  2 +-
 pkgs/servers/etebase/pydantic.patch | 39 +++++++++++++++++++++++++++++
 2 files changed, 40 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/servers/etebase/pydantic.patch

diff --git a/pkgs/servers/etebase/default.nix b/pkgs/servers/etebase/default.nix
index f397b78eca0b..90e4f6c56454 100644
--- a/pkgs/servers/etebase/default.nix
+++ b/pkgs/servers/etebase/default.nix
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     hash = "sha256-+MSNX+CFmIQII+SFjM2TQKCgRMOTdsOIVAP8ur4WjQY=";
   };
 
-  patches = [ ./secret.patch ];
+  patches = [ ./pydantic.patch ./secret.patch ];
 
   propagatedBuildInputs = [
     aiofiles
diff --git a/pkgs/servers/etebase/pydantic.patch b/pkgs/servers/etebase/pydantic.patch
new file mode 100644
index 000000000000..c8c31f06f442
--- /dev/null
+++ b/pkgs/servers/etebase/pydantic.patch
@@ -0,0 +1,39 @@
+diff --git a/etebase_server/fastapi/exceptions.py b/etebase_server/fastapi/exceptions.py
+index 1a98fcb..e93b002 100644
+--- a/etebase_server/fastapi/exceptions.py
++++ b/etebase_server/fastapi/exceptions.py
+@@ -1,7 +1,7 @@
+ from fastapi import status, HTTPException
+ import typing as t
+ 
+-from pydantic import BaseModel
++from pydantic.v1 import BaseModel
+ from django.core.exceptions import ValidationError as DjangoValidationError
+ 
+ 
+diff --git a/etebase_server/fastapi/msgpack.py b/etebase_server/fastapi/msgpack.py
+index 3871d15..e702e25 100644
+--- a/etebase_server/fastapi/msgpack.py
++++ b/etebase_server/fastapi/msgpack.py
+@@ -1,7 +1,7 @@
+ import typing as t
+ 
+ from fastapi.routing import APIRoute, get_request_handler
+-from pydantic import BaseModel
++from pydantic.v1 import BaseModel
+ from starlette.requests import Request
+ from starlette.responses import Response
+ 
+diff --git a/etebase_server/fastapi/utils.py b/etebase_server/fastapi/utils.py
+index 334633c..7d8242d 100644
+--- a/etebase_server/fastapi/utils.py
++++ b/etebase_server/fastapi/utils.py
+@@ -5,7 +5,7 @@ import msgpack
+ import base64
+ 
+ from fastapi import status, Query, Depends
+-from pydantic import BaseModel as PyBaseModel
++from pydantic.v1 import BaseModel as PyBaseModel
+ 
+ from django.db.models import Model, QuerySet
+ from django.core.exceptions import ObjectDoesNotExist

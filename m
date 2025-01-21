From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] 2025-01-19: major updates
Date: Tue, 21 Jan 2025 23:49:55 +0000
Message-ID: <375144.c2605973966@nixpkgs.nixlore.dev>
In-Reply-To: <375144@nixpkgs.nixlore.dev>
References: <375144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375144#issuecomment-2605973966
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 The patch I'm trying to apply to oslo-utils isn't working properly

```patch
diff --git a/oslo_utils/secretutils.py b/oslo_utils/secretutils.py
index 3183865..83e00e8 100644
--- a/oslo_utils/secretutils.py
+++ b/oslo_utils/secretutils.py
@@ -46,13 +46,10 @@ def md5(string=b'', usedforsecurity=True):
     return hashlib.md5(string, usedforsecurity=usedforsecurity)  # nosec
 
 
-if ctypes.util.find_library("crypt"):
-    _libcrypt = ctypes.CDLL(ctypes.util.find_library("crypt"), use_errno=True)
-    _crypt = _libcrypt.crypt
-    _crypt.argtypes = (ctypes.c_char_p, ctypes.c_char_p)
-    _crypt.restype = ctypes.c_char_p
-else:
-    _crypt = None
+_libcrypt = ctypes.CDLL("@crypt@", use_errno=True)
+_crypt = _libcrypt.crypt
+_crypt.argtypes = (ctypes.c_char_p, ctypes.c_char_p)
+_crypt.restype = ctypes.c_char_p
 
 
 def crypt_mksalt(method):
```

The result of `_crypt(key, salt)` is `None` :man_shrugging: 

```
Traceback (most recent call last):

  File "/build/oslo.utils-8.0.0/oslo_utils/tests/test_secretutils.py", line 93, in test_password_crypt
secretutils.crypt_password('mytopsecret', '$5$mysalt$'))
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

  File "/build/oslo.utils-8.0.0/oslo_utils/secretutils.py", line 86, in crypt_password
return _crypt(key.encode('utf-8'), salt.encode('utf-8')).decode('utf-8')
       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

AttributeError: 'NoneType' object has no attribute 'decode'
```

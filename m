From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.wsgi-intercept: disable failing tests
Date: Wed, 28 Feb 2024 22:57:16 +0000
Message-ID: <269161.r1907609858@nixpkgs.nixlore.dev>
In-Reply-To: <269161@nixpkgs.nixlore.dev>
References: <269161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269161#pullrequestreview-1907609858
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

A bunch of other things fail currently on unstable. Please rebase ot a more current version and try working with that. Maybe an update is required.
Also the commit message isn't fixed
```
wsgi-intercept> ============================= test session starts ==============================
wsgi-intercept> platform linux -- Python 3.11.8, pytest-7.4.4, pluggy-1.4.0
wsgi-intercept> rootdir: /build/wsgi_intercept-1.12.1
wsgi-intercept> collected 81 items / 9 deselected / 72 selected
wsgi-intercept>
wsgi-intercept> wsgi_intercept/tests/test_http_client.py .....                           [  6%]
wsgi-intercept> wsgi_intercept/tests/test_httplib2.py ........                           [ 18%]
wsgi-intercept> wsgi_intercept/tests/test_interceptor.py ....................            [ 45%]
wsgi-intercept> wsgi_intercept/tests/test_module_interceptor.py ..                       [ 48%]
wsgi-intercept> wsgi_intercept/tests/test_requests.py .....FFF.                          [ 61%]
wsgi-intercept> wsgi_intercept/tests/test_response_headers.py ..                         [ 63%]
wsgi-intercept> wsgi_intercept/tests/test_urllib.py .......                              [ 73%]
wsgi-intercept> wsgi_intercept/tests/test_urllib3.py .....FFF.                           [ 86%]
wsgi-intercept> wsgi_intercept/tests/test_wsgi_compliance.py .........                   [ 98%]
wsgi-intercept> wsgi_intercept/tests/test_wsgiref.py .                                   [100%]
wsgi-intercept>
wsgi-intercept> =================================== FAILURES ===================================
wsgi-intercept> __________________________________ test_https __________________________________
wsgi-intercept>
wsgi-intercept>     def test_https():
wsgi-intercept>         with InstalledApp(wsgi_app.simple_app, host=HOST, port=443) as app:
wsgi-intercept> >           resp = requests.get('https://some_hopefully_nonexistant_domain:443/')
wsgi-intercept>
wsgi-intercept> wsgi_intercept/tests/test_requests.py:57:
wsgi-intercept> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
wsgi-intercept> /nix/store/va7cjgv91lkcja8jz846rd646d14sjbw-python3.11-requests-2.31.0/lib/python3.11/site-packages/requests/api.py:73: in get
wsgi-intercept>     return request("get", url, params=params, **kwargs)
wsgi-intercept> /nix/store/va7cjgv91lkcja8jz846rd646d14sjbw-python3.11-requests-2.31.0/lib/python3.11/site-packages/requests/api.py:59: in request
wsgi-intercept>     return session.request(method=method, url=url, **kwargs)
wsgi-intercept> /nix/store/va7cjgv91lkcja8jz846rd646d14sjbw-python3.11-requests-2.31.0/lib/python3.11/site-packages/requests/sessions.py:589: in request
wsgi-intercept>     resp = self.send(prep, **send_kwargs)
wsgi-intercept> /nix/store/va7cjgv91lkcja8jz846rd646d14sjbw-python3.11-requests-2.31.0/lib/python3.11/site-packages/requests/sessions.py:703: in send
wsgi-intercept>     r = adapter.send(request, **kwargs)
wsgi-intercept> /nix/store/va7cjgv91lkcja8jz846rd646d14sjbw-python3.11-requests-2.31.0/lib/python3.11/site-packages/requests/adapters.py:486: in send
wsgi-intercept>     resp = conn.urlopen(
wsgi-intercept> /nix/store/qb2kp8814k84rxhs0byhl6cgyfz1gljp-python3.11-urllib3-2.1.0/lib/python3.11/site-packages/urllib3/connectionpool.py:769: in urlopen
wsgi-intercept>     conn = self._get_conn(timeout=pool_timeout)
wsgi-intercept> /nix/store/qb2kp8814k84rxhs0byhl6cgyfz1gljp-python3.11-urllib3-2.1.0/lib/python3.11/site-packages/urllib3/connectionpool.py:295: in _get_conn
wsgi-intercept>     return conn or self._new_conn()
wsgi-intercept> /nix/store/qb2kp8814k84rxhs0byhl6cgyfz1gljp-python3.11-urllib3-2.1.0/lib/python3.11/site-packages/urllib3/connectionpool.py:1070: in _new_conn
wsgi-intercept>     return self.ConnectionCls(
wsgi-intercept> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
wsgi-intercept>
wsgi-intercept> self = <wsgi_intercept._urllib3.make_urllib3_override.<locals>.HTTPS_WSGIInterceptor object at 0x7ffff57884d0>
wsgi-intercept> args = ()
wsgi-intercept> kwargs = {'assert_fingerprint': None, 'assert_hostname': None, 'blocksize': 16384, 'ca_cert_dir': None, ...}
wsgi-intercept>
wsgi-intercept>     def __init__(self, *args, **kwargs):
wsgi-intercept>         if 'strict' in kwargs and sys.version_info > (3, 0):
wsgi-intercept>             kwargs.pop('strict')
wsgi-intercept>         kwargs.pop('socket_options', None)
wsgi-intercept>         kwargs.pop('key_password', None)
wsgi-intercept>         kwargs.pop('server_hostname', None)
wsgi-intercept> >       WSGI_HTTPSConnection.__init__(self, *args, **kwargs)
wsgi-intercept> E       TypeError: HTTPSConnection.__init__() got an unexpected keyword argument 'cert_reqs'
wsgi-intercept>
wsgi-intercept> wsgi_intercept/_urllib3.py:33: TypeError
wsgi-intercept> __________________ test_https_no_ssl_verification_intercepted __________________
wsgi-intercept>
wsgi-intercept>     def test_https_no_ssl_verification_intercepted():
wsgi-intercept>         with InstalledApp(wsgi_app.simple_app, host=HOST, port=443) as app:
wsgi-intercept> >           resp = requests.get('https://some_hopefully_nonexistant_domain:443/',
wsgi-intercept>                                 verify=False)
wsgi-intercept>
wsgi-intercept> wsgi_intercept/tests/test_requests.py:64:
wsgi-intercept> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
wsgi-intercept> /nix/store/va7cjgv91lkcja8jz846rd646d14sjbw-python3.11-requests-2.31.0/lib/python3.11/site-packages/requests/api.py:73: in get
wsgi-intercept>     return request("get", url, params=params, **kwargs)
wsgi-intercept> /nix/store/va7cjgv91lkcja8jz846rd646d14sjbw-python3.11-requests-2.31.0/lib/python3.11/site-packages/requests/api.py:59: in request
wsgi-intercept>     return session.request(method=method, url=url, **kwargs)
wsgi-intercept> /nix/store/va7cjgv91lkcja8jz846rd646d14sjbw-python3.11-requests-2.31.0/lib/python3.11/site-packages/requests/sessions.py:589: in request
wsgi-intercept>     resp = self.send(prep, **send_kwargs)
wsgi-intercept> /nix/store/va7cjgv91lkcja8jz846rd646d14sjbw-python3.11-requests-2.31.0/lib/python3.11/site-packages/requests/sessions.py:703: in send
wsgi-intercept>     r = adapter.send(request, **kwargs)
wsgi-intercept> /nix/store/va7cjgv91lkcja8jz846rd646d14sjbw-python3.11-requests-2.31.0/lib/python3.11/site-packages/requests/adapters.py:486: in send
wsgi-intercept>     resp = conn.urlopen(
wsgi-intercept> /nix/store/qb2kp8814k84rxhs0byhl6cgyfz1gljp-python3.11-urllib3-2.1.0/lib/python3.11/site-packages/urllib3/connectionpool.py:769: in urlopen
wsgi-intercept>     conn = self._get_conn(timeout=pool_timeout)
wsgi-intercept> /nix/store/qb2kp8814k84rxhs0byhl6cgyfz1gljp-python3.11-urllib3-2.1.0/lib/python3.11/site-packages/urllib3/connectionpool.py:295: in _get_conn
wsgi-intercept>     return conn or self._new_conn()
wsgi-intercept> /nix/store/qb2kp8814k84rxhs0byhl6cgyfz1gljp-python3.11-urllib3-2.1.0/lib/python3.11/site-packages/urllib3/connectionpool.py:1070: in _new_conn
wsgi-intercept>     return self.ConnectionCls(
wsgi-intercept> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
wsgi-intercept>
wsgi-intercept> self = <wsgi_intercept._urllib3.make_urllib3_override.<locals>.HTTPS_WSGIInterceptor object at 0x7ffff564e350>
wsgi-intercept> args = ()
wsgi-intercept> kwargs = {'assert_fingerprint': None, 'assert_hostname': None, 'blocksize': 16384, 'ca_cert_dir': None, ...}
wsgi-intercept>
wsgi-intercept>     def __init__(self, *args, **kwargs):
wsgi-intercept>         if 'strict' in kwargs and sys.version_info > (3, 0):
wsgi-intercept>             kwargs.pop('strict')
wsgi-intercept>         kwargs.pop('socket_options', None)
wsgi-intercept>         kwargs.pop('key_password', None)
wsgi-intercept>         kwargs.pop('server_hostname', None)
wsgi-intercept> >       WSGI_HTTPSConnection.__init__(self, *args, **kwargs)
wsgi-intercept> E       TypeError: HTTPSConnection.__init__() got an unexpected keyword argument 'cert_reqs'
wsgi-intercept>
wsgi-intercept> wsgi_intercept/_urllib3.py:33: TypeError
wsgi-intercept> ___________________________ test_https_default_port ____________________________
wsgi-intercept>
wsgi-intercept>     def test_https_default_port():
wsgi-intercept>         with InstalledApp(wsgi_app.simple_app, host=HOST, port=443) as app:
wsgi-intercept> >           resp = requests.get('https://some_hopefully_nonexistant_domain/')
wsgi-intercept>
wsgi-intercept> wsgi_intercept/tests/test_requests.py:80:
wsgi-intercept> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
wsgi-intercept> /nix/store/va7cjgv91lkcja8jz846rd646d14sjbw-python3.11-requests-2.31.0/lib/python3.11/site-packages/requests/api.py:73: in get
wsgi-intercept>     return request("get", url, params=params, **kwargs)
wsgi-intercept> /nix/store/va7cjgv91lkcja8jz846rd646d14sjbw-python3.11-requests-2.31.0/lib/python3.11/site-packages/requests/api.py:59: in request
wsgi-intercept>     return session.request(method=method, url=url, **kwargs)
wsgi-intercept> /nix/store/va7cjgv91lkcja8jz846rd646d14sjbw-python3.11-requests-2.31.0/lib/python3.11/site-packages/requests/sessions.py:589: in request
wsgi-intercept>     resp = self.send(prep, **send_kwargs)
wsgi-intercept> /nix/store/va7cjgv91lkcja8jz846rd646d14sjbw-python3.11-requests-2.31.0/lib/python3.11/site-packages/requests/sessions.py:703: in send
wsgi-intercept>     r = adapter.send(request, **kwargs)
wsgi-intercept> /nix/store/va7cjgv91lkcja8jz846rd646d14sjbw-python3.11-requests-2.31.0/lib/python3.11/site-packages/requests/adapters.py:486: in send
wsgi-intercept>     resp = conn.urlopen(
wsgi-intercept> /nix/store/qb2kp8814k84rxhs0byhl6cgyfz1gljp-python3.11-urllib3-2.1.0/lib/python3.11/site-packages/urllib3/connectionpool.py:769: in urlopen
wsgi-intercept>     conn = self._get_conn(timeout=pool_timeout)
wsgi-intercept> /nix/store/qb2kp8814k84rxhs0byhl6cgyfz1gljp-python3.11-urllib3-2.1.0/lib/python3.11/site-packages/urllib3/connectionpool.py:295: in _get_conn
wsgi-intercept>     return conn or self._new_conn()
wsgi-intercept> /nix/store/qb2kp8814k84rxhs0byhl6cgyfz1gljp-python3.11-urllib3-2.1.0/lib/python3.11/site-packages/urllib3/connectionpool.py:1070: in _new_conn
wsgi-intercept>     return self.ConnectionCls(
wsgi-intercept> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
wsgi-intercept>
wsgi-intercept> self = <wsgi_intercept._urllib3.make_urllib3_override.<locals>.HTTPS_WSGIInterceptor object at 0x7ffff54b3190>
wsgi-intercept> args = ()
wsgi-intercept> kwargs = {'assert_fingerprint': None, 'assert_hostname': None, 'blocksize': 16384, 'ca_cert_dir': None, ...}
wsgi-intercept>
wsgi-intercept>     def __init__(self, *args, **kwargs):
wsgi-intercept>         if 'strict' in kwargs and sys.version_info > (3, 0):
wsgi-intercept>             kwargs.pop('strict')
wsgi-intercept>         kwargs.pop('socket_options', None)
wsgi-intercept>         kwargs.pop('key_password', None)
wsgi-intercept>         kwargs.pop('server_hostname', None)
wsgi-intercept> >       WSGI_HTTPSConnection.__init__(self, *args, **kwargs)
wsgi-intercept> E       TypeError: HTTPSConnection.__init__() got an unexpected keyword argument 'cert_reqs'
wsgi-intercept>
wsgi-intercept> wsgi_intercept/_urllib3.py:33: TypeError
wsgi-intercept> __________________________________ test_https __________________________________
wsgi-intercept>
wsgi-intercept>     def test_https():
wsgi-intercept>         with InstalledApp(wsgi_app.simple_app, host=HOST, port=443) as app:
wsgi-intercept> >           resp = http.request(
wsgi-intercept>                 'GET', 'https://some_hopefully_nonexistant_domain:443/')
wsgi-intercept>
wsgi-intercept> wsgi_intercept/tests/test_urllib3.py:59:
wsgi-intercept> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
wsgi-intercept> /nix/store/qb2kp8814k84rxhs0byhl6cgyfz1gljp-python3.11-urllib3-2.1.0/lib/python3.11/site-packages/urllib3/_request_methods.py:110: in request
wsgi-intercept>     return self.request_encode_url(
wsgi-intercept> /nix/store/qb2kp8814k84rxhs0byhl6cgyfz1gljp-python3.11-urllib3-2.1.0/lib/python3.11/site-packages/urllib3/_request_methods.py:143: in request_encode_url
wsgi-intercept>     return self.urlopen(method, url, **extra_kw)
wsgi-intercept> /nix/store/qb2kp8814k84rxhs0byhl6cgyfz1gljp-python3.11-urllib3-2.1.0/lib/python3.11/site-packages/urllib3/poolmanager.py:444: in urlopen
wsgi-intercept>     response = conn.urlopen(method, u.request_uri, **kw)
wsgi-intercept> /nix/store/qb2kp8814k84rxhs0byhl6cgyfz1gljp-python3.11-urllib3-2.1.0/lib/python3.11/site-packages/urllib3/connectionpool.py:769: in urlopen
wsgi-intercept>     conn = self._get_conn(timeout=pool_timeout)
wsgi-intercept> /nix/store/qb2kp8814k84rxhs0byhl6cgyfz1gljp-python3.11-urllib3-2.1.0/lib/python3.11/site-packages/urllib3/connectionpool.py:295: in _get_conn
wsgi-intercept>     return conn or self._new_conn()
wsgi-intercept> /nix/store/qb2kp8814k84rxhs0byhl6cgyfz1gljp-python3.11-urllib3-2.1.0/lib/python3.11/site-packages/urllib3/connectionpool.py:1070: in _new_conn
wsgi-intercept>     return self.ConnectionCls(
wsgi-intercept> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
wsgi-intercept>
wsgi-intercept> self = <wsgi_intercept._urllib3.make_urllib3_override.<locals>.HTTPS_WSGIInterceptor object at 0x7ffff5d8af50>
wsgi-intercept> args = ()
wsgi-intercept> kwargs = {'assert_fingerprint': None, 'assert_hostname': None, 'blocksize': 16384, 'ca_cert_dir': None, ...}
wsgi-intercept>
wsgi-intercept>     def __init__(self, *args, **kwargs):
wsgi-intercept>         if 'strict' in kwargs and sys.version_info > (3, 0):
wsgi-intercept>             kwargs.pop('strict')
wsgi-intercept>         kwargs.pop('socket_options', None)
wsgi-intercept>         kwargs.pop('key_password', None)
wsgi-intercept>         kwargs.pop('server_hostname', None)
wsgi-intercept> >       WSGI_HTTPSConnection.__init__(self, *args, **kwargs)
wsgi-intercept> E       TypeError: HTTPSConnection.__init__() got an unexpected keyword argument 'cert_reqs'
wsgi-intercept>
wsgi-intercept> wsgi_intercept/_urllib3.py:33: TypeError
wsgi-intercept> ___________________________ test_https_default_port ____________________________
wsgi-intercept>
wsgi-intercept>     def test_https_default_port():
wsgi-intercept>         with InstalledApp(wsgi_app.simple_app, host=HOST, port=443) as app:
wsgi-intercept> >           resp = http.request(
wsgi-intercept>                 'GET', 'https://some_hopefully_nonexistant_domain/')
wsgi-intercept>
wsgi-intercept> wsgi_intercept/tests/test_urllib3.py:67:
wsgi-intercept> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
wsgi-intercept> /nix/store/qb2kp8814k84rxhs0byhl6cgyfz1gljp-python3.11-urllib3-2.1.0/lib/python3.11/site-packages/urllib3/_request_methods.py:110: in request
wsgi-intercept>     return self.request_encode_url(
wsgi-intercept> /nix/store/qb2kp8814k84rxhs0byhl6cgyfz1gljp-python3.11-urllib3-2.1.0/lib/python3.11/site-packages/urllib3/_request_methods.py:143: in request_encode_url
wsgi-intercept>     return self.urlopen(method, url, **extra_kw)
wsgi-intercept> /nix/store/qb2kp8814k84rxhs0byhl6cgyfz1gljp-python3.11-urllib3-2.1.0/lib/python3.11/site-packages/urllib3/poolmanager.py:444: in urlopen
wsgi-intercept>     response = conn.urlopen(method, u.request_uri, **kw)
wsgi-intercept> /nix/store/qb2kp8814k84rxhs0byhl6cgyfz1gljp-python3.11-urllib3-2.1.0/lib/python3.11/site-packages/urllib3/connectionpool.py:769: in urlopen
wsgi-intercept>     conn = self._get_conn(timeout=pool_timeout)
wsgi-intercept> /nix/store/qb2kp8814k84rxhs0byhl6cgyfz1gljp-python3.11-urllib3-2.1.0/lib/python3.11/site-packages/urllib3/connectionpool.py:295: in _get_conn
wsgi-intercept>     return conn or self._new_conn()
wsgi-intercept> /nix/store/qb2kp8814k84rxhs0byhl6cgyfz1gljp-python3.11-urllib3-2.1.0/lib/python3.11/site-packages/urllib3/connectionpool.py:1070: in _new_conn
wsgi-intercept>     return self.ConnectionCls(
wsgi-intercept> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
wsgi-intercept>
wsgi-intercept> self = <wsgi_intercept._urllib3.make_urllib3_override.<locals>.HTTPS_WSGIInterceptor object at 0x7ffff57a66d0>
wsgi-intercept> args = ()
wsgi-intercept> kwargs = {'assert_fingerprint': None, 'assert_hostname': None, 'blocksize': 16384, 'ca_cert_dir': None, ...}
wsgi-intercept>
wsgi-intercept>     def __init__(self, *args, **kwargs):
wsgi-intercept>         if 'strict' in kwargs and sys.version_info > (3, 0):
wsgi-intercept>             kwargs.pop('strict')
wsgi-intercept>         kwargs.pop('socket_options', None)
wsgi-intercept>         kwargs.pop('key_password', None)
wsgi-intercept>         kwargs.pop('server_hostname', None)
wsgi-intercept> >       WSGI_HTTPSConnection.__init__(self, *args, **kwargs)
wsgi-intercept> E       TypeError: HTTPSConnection.__init__() got an unexpected keyword argument 'cert_reqs'
wsgi-intercept>
wsgi-intercept> wsgi_intercept/_urllib3.py:33: TypeError
wsgi-intercept> _____________________________ test_socket_options ______________________________
wsgi-intercept>
wsgi-intercept>     def test_socket_options():
wsgi-intercept>         http = urllib3.PoolManager(socket_options=[])
wsgi-intercept>         with InstalledApp(wsgi_app.simple_app, host=HOST, port=80):
wsgi-intercept>             http.request('GET', 'http://some_hopefully_nonexistant_domain/')
wsgi-intercept>         with InstalledApp(wsgi_app.simple_app, host=HOST, port=443):
wsgi-intercept> >           http.request('GET', 'https://some_hopefully_nonexistant_domain/')
wsgi-intercept>
wsgi-intercept> wsgi_intercept/tests/test_urllib3.py:80:
wsgi-intercept> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
wsgi-intercept> /nix/store/qb2kp8814k84rxhs0byhl6cgyfz1gljp-python3.11-urllib3-2.1.0/lib/python3.11/site-packages/urllib3/_request_methods.py:110: in request
wsgi-intercept>     return self.request_encode_url(
wsgi-intercept> /nix/store/qb2kp8814k84rxhs0byhl6cgyfz1gljp-python3.11-urllib3-2.1.0/lib/python3.11/site-packages/urllib3/_request_methods.py:143: in request_encode_url
wsgi-intercept>     return self.urlopen(method, url, **extra_kw)
wsgi-intercept> /nix/store/qb2kp8814k84rxhs0byhl6cgyfz1gljp-python3.11-urllib3-2.1.0/lib/python3.11/site-packages/urllib3/poolmanager.py:444: in urlopen
wsgi-intercept>     response = conn.urlopen(method, u.request_uri, **kw)
wsgi-intercept> /nix/store/qb2kp8814k84rxhs0byhl6cgyfz1gljp-python3.11-urllib3-2.1.0/lib/python3.11/site-packages/urllib3/connectionpool.py:769: in urlopen
wsgi-intercept>     conn = self._get_conn(timeout=pool_timeout)
wsgi-intercept> /nix/store/qb2kp8814k84rxhs0byhl6cgyfz1gljp-python3.11-urllib3-2.1.0/lib/python3.11/site-packages/urllib3/connectionpool.py:295: in _get_conn
wsgi-intercept>     return conn or self._new_conn()
wsgi-intercept> /nix/store/qb2kp8814k84rxhs0byhl6cgyfz1gljp-python3.11-urllib3-2.1.0/lib/python3.11/site-packages/urllib3/connectionpool.py:1070: in _new_conn
wsgi-intercept>     return self.ConnectionCls(
wsgi-intercept> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
wsgi-intercept>
wsgi-intercept> self = <wsgi_intercept._urllib3.make_urllib3_override.<locals>.HTTPS_WSGIInterceptor object at 0x7ffff5465c10>
wsgi-intercept> args = ()
wsgi-intercept> kwargs = {'assert_fingerprint': None, 'assert_hostname': None, 'blocksize': 16384, 'ca_cert_dir': None, ...}
wsgi-intercept>
wsgi-intercept>     def __init__(self, *args, **kwargs):
wsgi-intercept>         if 'strict' in kwargs and sys.version_info > (3, 0):
wsgi-intercept>             kwargs.pop('strict')
wsgi-intercept>         kwargs.pop('socket_options', None)
wsgi-intercept>         kwargs.pop('key_password', None)
wsgi-intercept>         kwargs.pop('server_hostname', None)
wsgi-intercept> >       WSGI_HTTPSConnection.__init__(self, *args, **kwargs)
wsgi-intercept> E       TypeError: HTTPSConnection.__init__() got an unexpected keyword argument 'cert_reqs'
wsgi-intercept>
wsgi-intercept> wsgi_intercept/_urllib3.py:33: TypeError
wsgi-intercept> =========================== short test summary info ============================
wsgi-intercept> FAILED wsgi_intercept/tests/test_requests.py::test_https - TypeError: HTTPSConnection.__init__() got an unexpected keyword argument 'c...
wsgi-intercept> FAILED wsgi_intercept/tests/test_requests.py::test_https_no_ssl_verification_intercepted - TypeError: HTTPSConnection.__init__() got an unexpected keyword argument 'c...
wsgi-intercept> FAILED wsgi_intercept/tests/test_requests.py::test_https_default_port - TypeError: HTTPSConnection.__init__() got an unexpected keyword argument 'c...
wsgi-intercept> FAILED wsgi_intercept/tests/test_urllib3.py::test_https - TypeError: HTTPSConnection.__init__() got an unexpected keyword argument 'c...
wsgi-intercept> FAILED wsgi_intercept/tests/test_urllib3.py::test_https_default_port - TypeError: HTTPSConnection.__init__() got an unexpected keyword argument 'c...
wsgi-intercept> FAILED wsgi_intercept/tests/test_urllib3.py::test_socket_options - TypeError: HTTPSConnection.__init__() got an unexpected keyword argument 'c...
wsgi-intercept> ================== 6 failed, 66 passed, 9 deselected in 0.42s ==================
```

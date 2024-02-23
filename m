From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311: 3.11.7 -> 3.11.8; python312: 3.12.1 -> 3.12.2
Date: Fri, 23 Feb 2024 17:01:29 +0000
Message-ID: <287090.c1961682486@nixpkgs.nixlore.dev>
In-Reply-To: <287090@nixpkgs.nixlore.dev>
References: <287090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287090#issuecomment-1961682486
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this broke python311.pkgs.autobahn.
```
============================= test session starts ==============================
platform linux -- Python 3.11.8, pytest-7.4.4, pluggy-1.4.0
rootdir: /build/autobahn-23.6.2
configfile: setup.cfg
plugins: asyncio-0.23.5
asyncio: mode=Mode.STRICT
collected 285 items

autobahn/asyncio/test/test_aio_rawsocket.py .........                    [  3%]
autobahn/asyncio/test/test_aio_websocket.py ...                          [  4%]
autobahn/asyncio/test/test_wamp_runner.py .....                          [  5%]
autobahn/nvx/test/test_nvx_utf8validator.py ...                          [  7%]
autobahn/rawsocket/test/test_rawsocket_url.py .......................... [ 16%]
...                                                                      [ 17%]
autobahn/test/test_rng.py ss                                             [ 17%]
autobahn/test/test_util.py .....                                         [ 19%]
autobahn/wamp/test/test_wamp_auth.py ..............                      [ 24%]
autobahn/wamp/test/test_wamp_component_aio.py ss                         [ 25%]
autobahn/wamp/test/test_wamp_cryptobox.py s                              [ 25%]
autobahn/wamp/test/test_wamp_cryptosign.py FF.F......                    [ 29%]
autobahn/wamp/test/test_wamp_exception.py ..                             [ 29%]
autobahn/wamp/test/test_wamp_identifiers.py ...                          [ 30%]
autobahn/wamp/test/test_wamp_message.py ................................ [ 42%]
...............................                                          [ 52%]
autobahn/wamp/test/test_wamp_protocol_peer.py ..                         [ 53%]
autobahn/wamp/test/test_wamp_scram.py .                                  [ 54%]
autobahn/wamp/test/test_wamp_serializer.py ..............                [ 58%]
autobahn/wamp/test/test_wamp_session_details.py ..                       [ 59%]
autobahn/wamp/test/test_wamp_transport_details.py ....                   [ 61%]
autobahn/wamp/test/test_wamp_uri_pattern.py ................             [ 66%]
autobahn/websocket/test/test_websocket_protocol.py FFFFFFFFFF            [ 70%]
autobahn/websocket/test/test_websocket_url.py .......................... [ 79%]
...                                                                      [ 80%]
autobahn/xbr/test/test_xbr_eip712.py ssssss                              [ 82%]
autobahn/xbr/test/test_xbr_frealm.py sssss                               [ 84%]
autobahn/xbr/test/test_xbr_schema_demo.py ss                             [ 84%]
autobahn/xbr/test/test_xbr_schema_wamp.py sssssssssssss                  [ 89%]
autobahn/xbr/test/test_xbr_schema_wamp_control.py ssssssssss             [ 92%]
autobahn/xbr/test/test_xbr_secmod.py ssssssssssssssss                    [ 98%]
autobahn/xbr/test/test_xbr_web3.py ssss                                  [100%]

=================================== FAILURES ===================================
_________________________ TestSigVectors.test_vectors __________________________

self = <autobahn.wamp.test.test_wamp_cryptosign.TestSigVectors testMethod=test_vectors>

    def test_vectors(self):
        session = Mock()

        for testvec in test_vectors_1:
            # setup fake transport details including fake channel_id
            if testvec['channel_id']:
                channel_id = binascii.a2b_hex(testvec['channel_id'])
                channel_id_type = 'tls-unique'
                session._transport.transport_details = types.TransportDetails(channel_id={'tls-unique': channel_id})
            else:
                channel_id = None
                channel_id_type = None
                session._transport.transport_details = types.TransportDetails(channel_id=None)

            # private signing key (the seed for it)
            private_key = CryptosignKey.from_bytes(binascii.a2b_hex(testvec['private_key']))

            # the fake challenge we've received
            challenge = types.Challenge("cryptosign", dict(challenge=testvec['challenge']))

            # ok, now sign the challenge
>           f_signed = private_key.sign_challenge(challenge,
                                                  channel_id=channel_id,
                                                  channel_id_type=channel_id_type)

autobahn/wamp/test/test_wamp_cryptosign.py:132:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
autobahn/wamp/cryptosign.py:521: in sign_challenge
    return _sign_challenge(data, self.sign)
autobahn/wamp/cryptosign.py:436: in _sign_challenge
    txaio.add_callbacks(d1, process, None)
/nix/store/vypcah1m581dsp87zjyd3c61ns40wlcn-python3.11-txaio-23.1.1/lib/python3.11/site-packages/txaio/aio.py:493: in add_callbacks
    return future.add_done_callback(done)
/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/asyncio/base_events.py:762: in call_soon
    self._check_closed()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <_UnixSelectorEventLoop running=False closed=True debug=False>

    def _check_closed(self):
        if self._closed:
>           raise RuntimeError('Event loop is closed')
E           RuntimeError: Event loop is closed

/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/asyncio/base_events.py:520: RuntimeError
_________________________ TestAuth.test_authenticator __________________________

self = <autobahn.wamp.test.test_wamp_cryptosign.TestAuth testMethod=test_authenticator>

    def test_authenticator(self):
        authenticator = create_authenticator(
            "cryptosign",
            authid="someone",
            authextra={'channel_binding': 'tls-unique'},
            privkey=self.privkey_hex,
        )
        session = Mock()
        session._transport.transport_details = self.transport_details
        challenge = types.Challenge("cryptosign", dict(challenge="ff" * 32))
>       f_reply = authenticator.on_challenge(session, challenge)

autobahn/wamp/test/test_wamp_cryptosign.py:210:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
autobahn/wamp/auth.py:200: in on_challenge
    return self._privkey.sign_challenge(challenge,
autobahn/wamp/cryptosign.py:521: in sign_challenge
    return _sign_challenge(data, self.sign)
autobahn/wamp/cryptosign.py:436: in _sign_challenge
    txaio.add_callbacks(d1, process, None)
/nix/store/vypcah1m581dsp87zjyd3c61ns40wlcn-python3.11-txaio-23.1.1/lib/python3.11/site-packages/txaio/aio.py:493: in add_callbacks
    return future.add_done_callback(done)
/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/asyncio/base_events.py:762: in call_soon
    self._check_closed()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <_UnixSelectorEventLoop running=False closed=True debug=False>

    def _check_closed(self):
        if self._closed:
>           raise RuntimeError('Event loop is closed')
E           RuntimeError: Event loop is closed

/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/asyncio/base_events.py:520: RuntimeError
_____________________________ TestAuth.test_valid ______________________________

self = <autobahn.wamp.test.test_wamp_cryptosign.TestAuth testMethod=test_valid>

    def test_valid(self):
        session = Mock()
        session._transport.transport_details = self.transport_details

        challenge = types.Challenge("cryptosign", dict(challenge="ff" * 32))
>       f_signed = self.key.sign_challenge(challenge,
                                           channel_id=self.transport_details.channel_id['tls-unique'],
                                           channel_id_type='tls-unique')

autobahn/wamp/test/test_wamp_cryptosign.py:181:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
autobahn/wamp/cryptosign.py:521: in sign_challenge
    return _sign_challenge(data, self.sign)
autobahn/wamp/cryptosign.py:436: in _sign_challenge
    txaio.add_callbacks(d1, process, None)
/nix/store/vypcah1m581dsp87zjyd3c61ns40wlcn-python3.11-txaio-23.1.1/lib/python3.11/site-packages/txaio/aio.py:493: in add_callbacks
    return future.add_done_callback(done)
/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/asyncio/base_events.py:762: in call_soon
    self._check_closed()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <_UnixSelectorEventLoop running=False closed=True debug=False>

    def _check_closed(self):
        if self._closed:
>           raise RuntimeError('Event loop is closed')
E           RuntimeError: Event loop is closed

/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/asyncio/base_events.py:520: RuntimeError
_________________ WebSocketClientProtocolTests.test_auto_ping __________________

self = <txaio._common._BatchedTimer object at 0x7ffff3ecd390>, delay = 5
func = <bound method WebSocketProtocol.onOpenHandshakeTimeout of <autobahn.websocket.protocol.WebSocketClientProtocol object at 0x7ffff3e70390>>
args = (), kwargs = {}, now = 15784694.660429725, real_time = 15784699000
call = <txaio._common._BatchedCall object at 0x7ffff3e46890>
diff = 4.339570274576545

    def call_later(self, delay, func, *args, **kwargs):
        """
        IBatchedTimer API
        """
        # "quantize" the delay to the nearest bucket
        now = self._get_seconds()
        real_time = int(now + delay) * 1000
        real_time -= int(real_time % self._bucket_milliseconds)
        call = _BatchedCall(self, real_time, lambda: func(*args, **kwargs))
        try:
>           self._buckets[real_time][1].append(call)
E           KeyError: 15784699000

/nix/store/vypcah1m581dsp87zjyd3c61ns40wlcn-python3.11-txaio-23.1.1/lib/python3.11/site-packages/txaio/_common.py:88: KeyError

During handling of the above exception, another exception occurred:

self = <autobahn.websocket.test.test_websocket_protocol.WebSocketClientProtocolTests testMethod=test_auto_ping>

    def setUp(self):
        t = FakeTransport()
        f = WebSocketClientFactory()
        f.log = txaio.make_logger()
        p = WebSocketClientProtocol()
        p.log = txaio.make_logger()
        p.factory = f
        p.transport = t
        p._transport_details = TransportDetails()

>       p._connectionMade()

autobahn/websocket/test/test_websocket_protocol.py:57:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
autobahn/websocket/protocol.py:3473: in _connectionMade
    WebSocketProtocol._connectionMade(self)
autobahn/websocket/protocol.py:1110: in _connectionMade
    self.openHandshakeTimeoutCall = self.factory._batched_timer.call_later(
/nix/store/vypcah1m581dsp87zjyd3c61ns40wlcn-python3.11-txaio-23.1.1/lib/python3.11/site-packages/txaio/_common.py:95: in call_later
    delayed_call = self._create_delayed_call(
/nix/store/vypcah1m581dsp87zjyd3c61ns40wlcn-python3.11-txaio-23.1.1/lib/python3.11/site-packages/txaio/aio.py:420: in call_later
    return self._loop.call_later(delay, real_call)
/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/asyncio/base_events.py:728: in call_later
    timer = self.call_at(self.time() + delay, callback, *args,
/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/asyncio/base_events.py:741: in call_at
    self._check_closed()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <_UnixSelectorEventLoop running=False closed=True debug=False>

    def _check_closed(self):
        if self._closed:
>           raise RuntimeError('Event loop is closed')
E           RuntimeError: Event loop is closed

/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/asyncio/base_events.py:520: RuntimeError
_________________ WebSocketServerProtocolTests.test_auto_ping __________________

self = <txaio._common._BatchedTimer object at 0x7ffff3b80750>, delay = 5
func = <bound method WebSocketProtocol.onOpenHandshakeTimeout of <autobahn.websocket.protocol.WebSocketServerProtocol object at 0x7ffff3b80c10>>
args = (), kwargs = {}, now = 15784694.931675935, real_time = 15784699000
call = <txaio._common._BatchedCall object at 0x7ffff3b81e10>
diff = 4.068324064835906

    def call_later(self, delay, func, *args, **kwargs):
        """
        IBatchedTimer API
        """
        # "quantize" the delay to the nearest bucket
        now = self._get_seconds()
        real_time = int(now + delay) * 1000
        real_time -= int(real_time % self._bucket_milliseconds)
        call = _BatchedCall(self, real_time, lambda: func(*args, **kwargs))
        try:
>           self._buckets[real_time][1].append(call)
E           KeyError: 15784699000

/nix/store/vypcah1m581dsp87zjyd3c61ns40wlcn-python3.11-txaio-23.1.1/lib/python3.11/site-packages/txaio/_common.py:88: KeyError

During handling of the above exception, another exception occurred:

self = <autobahn.websocket.test.test_websocket_protocol.WebSocketServerProtocolTests testMethod=test_auto_ping>

    def setUp(self):
        t = FakeTransport()
        f = WebSocketServerFactory()
        f.log = txaio.make_logger()
        p = WebSocketServerProtocol()
        p.log = txaio.make_logger()
        p.factory = f
        p.transport = t

>       p._connectionMade()

autobahn/websocket/test/test_websocket_protocol.py:121:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
autobahn/websocket/protocol.py:2574: in _connectionMade
    WebSocketProtocol._connectionMade(self)
autobahn/websocket/protocol.py:1110: in _connectionMade
    self.openHandshakeTimeoutCall = self.factory._batched_timer.call_later(
/nix/store/vypcah1m581dsp87zjyd3c61ns40wlcn-python3.11-txaio-23.1.1/lib/python3.11/site-packages/txaio/_common.py:95: in call_later
    delayed_call = self._create_delayed_call(
/nix/store/vypcah1m581dsp87zjyd3c61ns40wlcn-python3.11-txaio-23.1.1/lib/python3.11/site-packages/txaio/aio.py:420: in call_later
    return self._loop.call_later(delay, real_call)
/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/asyncio/base_events.py:728: in call_later
    timer = self.call_at(self.time() + delay, callback, *args,
/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/asyncio/base_events.py:741: in call_at
    self._check_closed()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <_UnixSelectorEventLoop running=False closed=True debug=False>

    def _check_closed(self):
        if self._closed:
>           raise RuntimeError('Event loop is closed')
E           RuntimeError: Event loop is closed

/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/asyncio/base_events.py:520: RuntimeError
_____ WebSocketServerProtocolTests.test_interpolate_server_status_template _____

self = <txaio._common._BatchedTimer object at 0x7ffff3becfd0>, delay = 5
func = <bound method WebSocketProtocol.onOpenHandshakeTimeout of <autobahn.websocket.protocol.WebSocketServerProtocol object at 0x7ffff3bed210>>
args = (), kwargs = {}, now = 15784695.211581213, real_time = 15784700000
call = <txaio._common._BatchedCall object at 0x7ffff3bedfd0>
diff = 4.788418786600232

    def call_later(self, delay, func, *args, **kwargs):
        """
        IBatchedTimer API
        """
        # "quantize" the delay to the nearest bucket
        now = self._get_seconds()
        real_time = int(now + delay) * 1000
        real_time -= int(real_time % self._bucket_milliseconds)
        call = _BatchedCall(self, real_time, lambda: func(*args, **kwargs))
        try:
>           self._buckets[real_time][1].append(call)
E           KeyError: 15784700000

/nix/store/vypcah1m581dsp87zjyd3c61ns40wlcn-python3.11-txaio-23.1.1/lib/python3.11/site-packages/txaio/_common.py:88: KeyError

During handling of the above exception, another exception occurred:

self = <autobahn.websocket.test.test_websocket_protocol.WebSocketServerProtocolTests testMethod=test_interpolate_server_status_template>

    def setUp(self):
        t = FakeTransport()
        f = WebSocketServerFactory()
        f.log = txaio.make_logger()
        p = WebSocketServerProtocol()
        p.log = txaio.make_logger()
        p.factory = f
        p.transport = t

>       p._connectionMade()

autobahn/websocket/test/test_websocket_protocol.py:121:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
autobahn/websocket/protocol.py:2574: in _connectionMade
    WebSocketProtocol._connectionMade(self)
autobahn/websocket/protocol.py:1110: in _connectionMade
    self.openHandshakeTimeoutCall = self.factory._batched_timer.call_later(
/nix/store/vypcah1m581dsp87zjyd3c61ns40wlcn-python3.11-txaio-23.1.1/lib/python3.11/site-packages/txaio/_common.py:95: in call_later
    delayed_call = self._create_delayed_call(
/nix/store/vypcah1m581dsp87zjyd3c61ns40wlcn-python3.11-txaio-23.1.1/lib/python3.11/site-packages/txaio/aio.py:420: in call_later
    return self._loop.call_later(delay, real_call)
/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/asyncio/base_events.py:728: in call_later
    timer = self.call_at(self.time() + delay, callback, *args,
/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/asyncio/base_events.py:741: in call_at
    self._check_closed()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <_UnixSelectorEventLoop running=False closed=True debug=False>

    def _check_closed(self):
        if self._closed:
>           raise RuntimeError('Event loop is closed')
E           RuntimeError: Event loop is closed

/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/asyncio/base_events.py:520: RuntimeError
________ WebSocketServerProtocolTests.test_sendClose_invalid_code_type _________

self = <txaio._common._BatchedTimer object at 0x7ffff3e70f90>, delay = 5
func = <bound method WebSocketProtocol.onOpenHandshakeTimeout of <autobahn.websocket.protocol.WebSocketServerProtocol object at 0x7ffff3ecc8d0>>
args = (), kwargs = {}, now = 15784695.58878555, real_time = 15784700000
call = <txaio._common._BatchedCall object at 0x7ffff3ecc950>
diff = 4.411214450374246

    def call_later(self, delay, func, *args, **kwargs):
        """
        IBatchedTimer API
        """
        # "quantize" the delay to the nearest bucket
        now = self._get_seconds()
        real_time = int(now + delay) * 1000
        real_time -= int(real_time % self._bucket_milliseconds)
        call = _BatchedCall(self, real_time, lambda: func(*args, **kwargs))
        try:
>           self._buckets[real_time][1].append(call)
E           KeyError: 15784700000

/nix/store/vypcah1m581dsp87zjyd3c61ns40wlcn-python3.11-txaio-23.1.1/lib/python3.11/site-packages/txaio/_common.py:88: KeyError

During handling of the above exception, another exception occurred:

self = <autobahn.websocket.test.test_websocket_protocol.WebSocketServerProtocolTests testMethod=test_sendClose_invalid_code_type>

    def setUp(self):
        t = FakeTransport()
        f = WebSocketServerFactory()
        f.log = txaio.make_logger()
        p = WebSocketServerProtocol()
        p.log = txaio.make_logger()
        p.factory = f
        p.transport = t

>       p._connectionMade()

autobahn/websocket/test/test_websocket_protocol.py:121:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
autobahn/websocket/protocol.py:2574: in _connectionMade
    WebSocketProtocol._connectionMade(self)
autobahn/websocket/protocol.py:1110: in _connectionMade
    self.openHandshakeTimeoutCall = self.factory._batched_timer.call_later(
/nix/store/vypcah1m581dsp87zjyd3c61ns40wlcn-python3.11-txaio-23.1.1/lib/python3.11/site-packages/txaio/_common.py:95: in call_later
    delayed_call = self._create_delayed_call(
/nix/store/vypcah1m581dsp87zjyd3c61ns40wlcn-python3.11-txaio-23.1.1/lib/python3.11/site-packages/txaio/aio.py:420: in call_later
    return self._loop.call_later(delay, real_call)
/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/asyncio/base_events.py:728: in call_later
    timer = self.call_at(self.time() + delay, callback, *args,
/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/asyncio/base_events.py:741: in call_at
    self._check_closed()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <_UnixSelectorEventLoop running=False closed=True debug=False>

    def _check_closed(self):
        if self._closed:
>           raise RuntimeError('Event loop is closed')
E           RuntimeError: Event loop is closed

/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/asyncio/base_events.py:520: RuntimeError
________ WebSocketServerProtocolTests.test_sendClose_invalid_code_value ________

self = <txaio._common._BatchedTimer object at 0x7ffff3e8c2d0>, delay = 5
func = <bound method WebSocketProtocol.onOpenHandshakeTimeout of <autobahn.websocket.protocol.WebSocketServerProtocol object at 0x7ffff3e749d0>>
args = (), kwargs = {}, now = 15784695.90152522, real_time = 15784700000
call = <txaio._common._BatchedCall object at 0x7ffff3844950>
diff = 4.098474780097604

    def call_later(self, delay, func, *args, **kwargs):
        """
        IBatchedTimer API
        """
        # "quantize" the delay to the nearest bucket
        now = self._get_seconds()
        real_time = int(now + delay) * 1000
        real_time -= int(real_time % self._bucket_milliseconds)
        call = _BatchedCall(self, real_time, lambda: func(*args, **kwargs))
        try:
>           self._buckets[real_time][1].append(call)
E           KeyError: 15784700000

/nix/store/vypcah1m581dsp87zjyd3c61ns40wlcn-python3.11-txaio-23.1.1/lib/python3.11/site-packages/txaio/_common.py:88: KeyError

During handling of the above exception, another exception occurred:

self = <autobahn.websocket.test.test_websocket_protocol.WebSocketServerProtocolTests testMethod=test_sendClose_invalid_code_value>

    def setUp(self):
        t = FakeTransport()
        f = WebSocketServerFactory()
        f.log = txaio.make_logger()
        p = WebSocketServerProtocol()
        p.log = txaio.make_logger()
        p.factory = f
        p.transport = t

>       p._connectionMade()

autobahn/websocket/test/test_websocket_protocol.py:121:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
autobahn/websocket/protocol.py:2574: in _connectionMade
    WebSocketProtocol._connectionMade(self)
autobahn/websocket/protocol.py:1110: in _connectionMade
    self.openHandshakeTimeoutCall = self.factory._batched_timer.call_later(
/nix/store/vypcah1m581dsp87zjyd3c61ns40wlcn-python3.11-txaio-23.1.1/lib/python3.11/site-packages/txaio/_common.py:95: in call_later
    delayed_call = self._create_delayed_call(
/nix/store/vypcah1m581dsp87zjyd3c61ns40wlcn-python3.11-txaio-23.1.1/lib/python3.11/site-packages/txaio/aio.py:420: in call_later
    return self._loop.call_later(delay, real_call)
/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/asyncio/base_events.py:728: in call_later
    timer = self.call_at(self.time() + delay, callback, *args,
/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/asyncio/base_events.py:741: in call_at
    self._check_closed()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <_UnixSelectorEventLoop running=False closed=True debug=False>

    def _check_closed(self):
        if self._closed:
>           raise RuntimeError('Event loop is closed')
E           RuntimeError: Event loop is closed

/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/asyncio/base_events.py:520: RuntimeError
_______________ WebSocketServerProtocolTests.test_sendClose_none _______________

self = <txaio._common._BatchedTimer object at 0x7ffff38e96d0>, delay = 5
func = <bound method WebSocketProtocol.onOpenHandshakeTimeout of <autobahn.websocket.protocol.WebSocketServerProtocol object at 0x7ffff45a5950>>
args = (), kwargs = {}, now = 15784696.198774036, real_time = 15784701000
call = <txaio._common._BatchedCall object at 0x7ffff3e80990>
diff = 4.8012259639799595

    def call_later(self, delay, func, *args, **kwargs):
        """
        IBatchedTimer API
        """
        # "quantize" the delay to the nearest bucket
        now = self._get_seconds()
        real_time = int(now + delay) * 1000
        real_time -= int(real_time % self._bucket_milliseconds)
        call = _BatchedCall(self, real_time, lambda: func(*args, **kwargs))
        try:
>           self._buckets[real_time][1].append(call)
E           KeyError: 15784701000

/nix/store/vypcah1m581dsp87zjyd3c61ns40wlcn-python3.11-txaio-23.1.1/lib/python3.11/site-packages/txaio/_common.py:88: KeyError

During handling of the above exception, another exception occurred:

self = <autobahn.websocket.test.test_websocket_protocol.WebSocketServerProtocolTests testMethod=test_sendClose_none>

    def setUp(self):
        t = FakeTransport()
        f = WebSocketServerFactory()
        f.log = txaio.make_logger()
        p = WebSocketServerProtocol()
        p.log = txaio.make_logger()
        p.factory = f
        p.transport = t

>       p._connectionMade()

autobahn/websocket/test/test_websocket_protocol.py:121:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
autobahn/websocket/protocol.py:2574: in _connectionMade
    WebSocketProtocol._connectionMade(self)
autobahn/websocket/protocol.py:1110: in _connectionMade
    self.openHandshakeTimeoutCall = self.factory._batched_timer.call_later(
/nix/store/vypcah1m581dsp87zjyd3c61ns40wlcn-python3.11-txaio-23.1.1/lib/python3.11/site-packages/txaio/_common.py:95: in call_later
    delayed_call = self._create_delayed_call(
/nix/store/vypcah1m581dsp87zjyd3c61ns40wlcn-python3.11-txaio-23.1.1/lib/python3.11/site-packages/txaio/aio.py:420: in call_later
    return self._loop.call_later(delay, real_call)
/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/asyncio/base_events.py:728: in call_later
    timer = self.call_at(self.time() + delay, callback, *args,
/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/asyncio/base_events.py:741: in call_at
    self._check_closed()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <_UnixSelectorEventLoop running=False closed=True debug=False>

    def _check_closed(self):
        if self._closed:
>           raise RuntimeError('Event loop is closed')
E           RuntimeError: Event loop is closed

/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/asyncio/base_events.py:520: RuntimeError
_______ WebSocketServerProtocolTests.test_sendClose_reason_with_no_code ________

self = <txaio._common._BatchedTimer object at 0x7ffff3e702d0>, delay = 5
func = <bound method WebSocketProtocol.onOpenHandshakeTimeout of <autobahn.websocket.protocol.WebSocketServerProtocol object at 0x7ffff3e71050>>
args = (), kwargs = {}, now = 15784696.499209803, real_time = 15784701000
call = <txaio._common._BatchedCall object at 0x7ffff3e6d910>
diff = 4.500790197402239

    def call_later(self, delay, func, *args, **kwargs):
        """
        IBatchedTimer API
        """
        # "quantize" the delay to the nearest bucket
        now = self._get_seconds()
        real_time = int(now + delay) * 1000
        real_time -= int(real_time % self._bucket_milliseconds)
        call = _BatchedCall(self, real_time, lambda: func(*args, **kwargs))
        try:
>           self._buckets[real_time][1].append(call)
E           KeyError: 15784701000

/nix/store/vypcah1m581dsp87zjyd3c61ns40wlcn-python3.11-txaio-23.1.1/lib/python3.11/site-packages/txaio/_common.py:88: KeyError

During handling of the above exception, another exception occurred:

self = <autobahn.websocket.test.test_websocket_protocol.WebSocketServerProtocolTests testMethod=test_sendClose_reason_with_no_code>

    def setUp(self):
        t = FakeTransport()
        f = WebSocketServerFactory()
        f.log = txaio.make_logger()
        p = WebSocketServerProtocol()
        p.log = txaio.make_logger()
        p.factory = f
        p.transport = t

>       p._connectionMade()

autobahn/websocket/test/test_websocket_protocol.py:121:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
autobahn/websocket/protocol.py:2574: in _connectionMade
    WebSocketProtocol._connectionMade(self)
autobahn/websocket/protocol.py:1110: in _connectionMade
    self.openHandshakeTimeoutCall = self.factory._batched_timer.call_later(
/nix/store/vypcah1m581dsp87zjyd3c61ns40wlcn-python3.11-txaio-23.1.1/lib/python3.11/site-packages/txaio/_common.py:95: in call_later
    delayed_call = self._create_delayed_call(
/nix/store/vypcah1m581dsp87zjyd3c61ns40wlcn-python3.11-txaio-23.1.1/lib/python3.11/site-packages/txaio/aio.py:420: in call_later
    return self._loop.call_later(delay, real_call)
/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/asyncio/base_events.py:728: in call_later
    timer = self.call_at(self.time() + delay, callback, *args,
/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/asyncio/base_events.py:741: in call_at
    self._check_closed()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <_UnixSelectorEventLoop running=False closed=True debug=False>

    def _check_closed(self):
        if self._closed:
>           raise RuntimeError('Event loop is closed')
E           RuntimeError: Event loop is closed

/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/asyncio/base_events.py:520: RuntimeError
____________ WebSocketServerProtocolTests.test_sendClose_str_reason ____________

self = <txaio._common._BatchedTimer object at 0x7ffff3e835d0>, delay = 5
func = <bound method WebSocketProtocol.onOpenHandshakeTimeout of <autobahn.websocket.protocol.WebSocketServerProtocol object at 0x7ffff3e81350>>
args = (), kwargs = {}, now = 15784696.789610028, real_time = 15784701000
call = <txaio._common._BatchedCall object at 0x7ffff3864c90>
diff = 4.210389971733093

    def call_later(self, delay, func, *args, **kwargs):
        """
        IBatchedTimer API
        """
        # "quantize" the delay to the nearest bucket
        now = self._get_seconds()
        real_time = int(now + delay) * 1000
        real_time -= int(real_time % self._bucket_milliseconds)
        call = _BatchedCall(self, real_time, lambda: func(*args, **kwargs))
        try:
>           self._buckets[real_time][1].append(call)
E           KeyError: 15784701000

/nix/store/vypcah1m581dsp87zjyd3c61ns40wlcn-python3.11-txaio-23.1.1/lib/python3.11/site-packages/txaio/_common.py:88: KeyError

During handling of the above exception, another exception occurred:

self = <autobahn.websocket.test.test_websocket_protocol.WebSocketServerProtocolTests testMethod=test_sendClose_str_reason>

    def setUp(self):
        t = FakeTransport()
        f = WebSocketServerFactory()
        f.log = txaio.make_logger()
        p = WebSocketServerProtocol()
        p.log = txaio.make_logger()
        p.factory = f
        p.transport = t

>       p._connectionMade()

autobahn/websocket/test/test_websocket_protocol.py:121:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
autobahn/websocket/protocol.py:2574: in _connectionMade
    WebSocketProtocol._connectionMade(self)
autobahn/websocket/protocol.py:1110: in _connectionMade
    self.openHandshakeTimeoutCall = self.factory._batched_timer.call_later(
/nix/store/vypcah1m581dsp87zjyd3c61ns40wlcn-python3.11-txaio-23.1.1/lib/python3.11/site-packages/txaio/_common.py:95: in call_later
    delayed_call = self._create_delayed_call(
/nix/store/vypcah1m581dsp87zjyd3c61ns40wlcn-python3.11-txaio-23.1.1/lib/python3.11/site-packages/txaio/aio.py:420: in call_later
    return self._loop.call_later(delay, real_call)
/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/asyncio/base_events.py:728: in call_later
    timer = self.call_at(self.time() + delay, callback, *args,
/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/asyncio/base_events.py:741: in call_at
    self._check_closed()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <_UnixSelectorEventLoop running=False closed=True debug=False>

    def _check_closed(self):
        if self._closed:
>           raise RuntimeError('Event loop is closed')
E           RuntimeError: Event loop is closed

/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/asyncio/base_events.py:520: RuntimeError
_____________ WebSocketServerProtocolTests.test_sendClose_toolong ______________

self = <txaio._common._BatchedTimer object at 0x7ffff3e70990>, delay = 5
func = <bound method WebSocketProtocol.onOpenHandshakeTimeout of <autobahn.websocket.protocol.WebSocketServerProtocol object at 0x7ffff3e73cd0>>
args = (), kwargs = {}, now = 15784697.131240372, real_time = 15784702000
call = <txaio._common._BatchedCall object at 0x7ffff3e6d010>
diff = 4.868759628385305

    def call_later(self, delay, func, *args, **kwargs):
        """
        IBatchedTimer API
        """
        # "quantize" the delay to the nearest bucket
        now = self._get_seconds()
        real_time = int(now + delay) * 1000
        real_time -= int(real_time % self._bucket_milliseconds)
        call = _BatchedCall(self, real_time, lambda: func(*args, **kwargs))
        try:
>           self._buckets[real_time][1].append(call)
E           KeyError: 15784702000

/nix/store/vypcah1m581dsp87zjyd3c61ns40wlcn-python3.11-txaio-23.1.1/lib/python3.11/site-packages/txaio/_common.py:88: KeyError

During handling of the above exception, another exception occurred:

self = <autobahn.websocket.test.test_websocket_protocol.WebSocketServerProtocolTests testMethod=test_sendClose_toolong>

    def setUp(self):
        t = FakeTransport()
        f = WebSocketServerFactory()
        f.log = txaio.make_logger()
        p = WebSocketServerProtocol()
        p.log = txaio.make_logger()
        p.factory = f
        p.transport = t

>       p._connectionMade()

autobahn/websocket/test/test_websocket_protocol.py:121:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
autobahn/websocket/protocol.py:2574: in _connectionMade
    WebSocketProtocol._connectionMade(self)
autobahn/websocket/protocol.py:1110: in _connectionMade
    self.openHandshakeTimeoutCall = self.factory._batched_timer.call_later(
/nix/store/vypcah1m581dsp87zjyd3c61ns40wlcn-python3.11-txaio-23.1.1/lib/python3.11/site-packages/txaio/_common.py:95: in call_later
    delayed_call = self._create_delayed_call(
/nix/store/vypcah1m581dsp87zjyd3c61ns40wlcn-python3.11-txaio-23.1.1/lib/python3.11/site-packages/txaio/aio.py:420: in call_later
    return self._loop.call_later(delay, real_call)
/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/asyncio/base_events.py:728: in call_later
    timer = self.call_at(self.time() + delay, callback, *args,
/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/asyncio/base_events.py:741: in call_at
    self._check_closed()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <_UnixSelectorEventLoop running=False closed=True debug=False>

    def _check_closed(self):
        if self._closed:
>           raise RuntimeError('Event loop is closed')
E           RuntimeError: Event loop is closed

/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/asyncio/base_events.py:520: RuntimeError
__________ WebSocketServerProtocolTests.test_sendClose_unicode_reason __________

self = <txaio._common._BatchedTimer object at 0x7ffff3865690>, delay = 5
func = <bound method WebSocketProtocol.onOpenHandshakeTimeout of <autobahn.websocket.protocol.WebSocketServerProtocol object at 0x7ffff3867c50>>
args = (), kwargs = {}, now = 15784697.32513388, real_time = 15784702000
call = <txaio._common._BatchedCall object at 0x7ffff3865e50>
diff = 4.674866119399667

    def call_later(self, delay, func, *args, **kwargs):
        """
        IBatchedTimer API
        """
        # "quantize" the delay to the nearest bucket
        now = self._get_seconds()
        real_time = int(now + delay) * 1000
        real_time -= int(real_time % self._bucket_milliseconds)
        call = _BatchedCall(self, real_time, lambda: func(*args, **kwargs))
        try:
>           self._buckets[real_time][1].append(call)
E           KeyError: 15784702000

/nix/store/vypcah1m581dsp87zjyd3c61ns40wlcn-python3.11-txaio-23.1.1/lib/python3.11/site-packages/txaio/_common.py:88: KeyError

During handling of the above exception, another exception occurred:

self = <autobahn.websocket.test.test_websocket_protocol.WebSocketServerProtocolTests testMethod=test_sendClose_unicode_reason>

    def setUp(self):
        t = FakeTransport()
        f = WebSocketServerFactory()
        f.log = txaio.make_logger()
        p = WebSocketServerProtocol()
        p.log = txaio.make_logger()
        p.factory = f
        p.transport = t

>       p._connectionMade()

autobahn/websocket/test/test_websocket_protocol.py:121:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
autobahn/websocket/protocol.py:2574: in _connectionMade
    WebSocketProtocol._connectionMade(self)
autobahn/websocket/protocol.py:1110: in _connectionMade
    self.openHandshakeTimeoutCall = self.factory._batched_timer.call_later(
/nix/store/vypcah1m581dsp87zjyd3c61ns40wlcn-python3.11-txaio-23.1.1/lib/python3.11/site-packages/txaio/_common.py:95: in call_later
    delayed_call = self._create_delayed_call(
/nix/store/vypcah1m581dsp87zjyd3c61ns40wlcn-python3.11-txaio-23.1.1/lib/python3.11/site-packages/txaio/aio.py:420: in call_later
    return self._loop.call_later(delay, real_call)
/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/asyncio/base_events.py:728: in call_later
    timer = self.call_at(self.time() + delay, callback, *args,
/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/asyncio/base_events.py:741: in call_at
    self._check_closed()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <_UnixSelectorEventLoop running=False closed=True debug=False>

    def _check_closed(self):
        if self._closed:
>           raise RuntimeError('Event loop is closed')
E           RuntimeError: Event loop is closed

/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/asyncio/base_events.py:520: RuntimeError
=============================== warnings summary ===============================
autobahn/wamp/test/test_wamp_component_aio.py::test_asyncio_component
  autobahn/wamp/test/test_wamp_component_aio.py:36: PytestWarning: The test <Function test_asyncio_component> is marked with '@pytest.mark.asyncio' but it is not an async function. Please remove the asyncio mark. If the test is not marked explicitly, check for global marks applied via 'pytestmark'.
    @pytest.mark.skipif(sys.version_info < (3, 5), reason="requires Python 3.5+")

autobahn/wamp/test/test_wamp_component_aio.py::test_asyncio_component_404
  autobahn/wamp/test/test_wamp_component_aio.py:77: PytestWarning: The test <Function test_asyncio_component_404> is marked with '@pytest.mark.asyncio' but it is not an async function. Please remove the asyncio mark. If the test is not marked explicitly, check for global marks applied via 'pytestmark'.
    @pytest.mark.skipif(sys.version_info < (3, 5), reason="requires Python 3.5+")

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED autobahn/wamp/test/test_wamp_cryptosign.py::TestSigVectors::test_vectors - RuntimeError: Event loop is closed
FAILED autobahn/wamp/test/test_wamp_cryptosign.py::TestAuth::test_authenticator - RuntimeError: Event loop is closed
FAILED autobahn/wamp/test/test_wamp_cryptosign.py::TestAuth::test_valid - RuntimeError: Event loop is closed
FAILED autobahn/websocket/test/test_websocket_protocol.py::WebSocketClientProtocolTests::test_auto_ping - RuntimeError: Event loop is closed
FAILED autobahn/websocket/test/test_websocket_protocol.py::WebSocketServerProtocolTests::test_auto_ping - RuntimeError: Event loop is closed
FAILED autobahn/websocket/test/test_websocket_protocol.py::WebSocketServerProtocolTests::test_interpolate_server_status_template - RuntimeError: Event loop is closed
FAILED autobahn/websocket/test/test_websocket_protocol.py::WebSocketServerProtocolTests::test_sendClose_invalid_code_type - RuntimeError: Event loop is closed
FAILED autobahn/websocket/test/test_websocket_protocol.py::WebSocketServerProtocolTests::test_sendClose_invalid_code_value - RuntimeError: Event loop is closed
FAILED autobahn/websocket/test/test_websocket_protocol.py::WebSocketServerProtocolTests::test_sendClose_none - RuntimeError: Event loop is closed
FAILED autobahn/websocket/test/test_websocket_protocol.py::WebSocketServerProtocolTests::test_sendClose_reason_with_no_code - RuntimeError: Event loop is closed
FAILED autobahn/websocket/test/test_websocket_protocol.py::WebSocketServerProtocolTests::test_sendClose_str_reason - RuntimeError: Event loop is closed
FAILED autobahn/websocket/test/test_websocket_protocol.py::WebSocketServerProtocolTests::test_sendClose_toolong - RuntimeError: Event loop is closed
FAILED autobahn/websocket/test/test_websocket_protocol.py::WebSocketServerProtocolTests::test_sendClose_unicode_reason - RuntimeError: Event loop is closed
=========== 13 failed, 211 passed, 61 skipped, 2 warnings in 11.93s ============
```

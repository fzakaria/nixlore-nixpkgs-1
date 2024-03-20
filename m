From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.jax: towards fixing dependencies
Date: Wed, 20 Mar 2024 02:39:57 +0000
Message-ID: <297146.c2008582227@nixpkgs.nixlore.dev>
In-Reply-To: <297146@nixpkgs.nixlore.dev>
References: <297146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297146#issuecomment-2008582227
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/google-deepmind/chex/pull/333 breaks distrax's tests.
e.g.
```
distrax> ___________ DeterministicTest.test_sample_dtype_float64__with_device ___________
distrax> [gw1] linux -- Python 3.11.8 /nix/store/3v2ch16fkl50i85n05h5ckss8pxx6836-python3-3.11.8/bin/python3.11
distrax> 
distrax> self = <distrax._src.distributions.deterministic_test.DeterministicTest testMethod=test_sample_dtype_float64__with_device>
distrax> dtype = <class 'jax.numpy.float64'>
distrax> 
distrax>     @chex.all_variants
distrax>     @parameterized.named_parameters(
distrax>         ('int32', jnp.int32),
distrax>         ('int64', jnp.int64),
distrax>         ('float32', jnp.float32),
distrax>         ('float64', jnp.float64))
distrax>     def test_sample_dtype(self, dtype):
distrax>       dist = self.distrax_cls(loc=jnp.zeros((), dtype=dtype))
distrax>       samples = self.variant(dist.sample)(seed=self.key)
distrax>       self.assertEqual(samples.dtype, dist.dtype)
distrax> >     chex.assert_type(samples, dtype)
distrax> 
distrax> distrax/_src/distributions/deterministic_test.py:113: 
distrax> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
distrax> /nix/store/0h9rhxq0mj1y474g3zafm9arkrq41lq8-python3.11-chex-0.1.86/lib/python3.11/site-packages/chex/_src/asserts_internal.py:278: in _chex_assert_fn
distrax>     host_assertion_fn(
distrax> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
distrax> 
distrax> custom_message = None, custom_message_format_vars = ()
distrax> include_default_message = True, exception_type = <class 'AssertionError'>
distrax> args = (Array(0., dtype=float32), <class 'jax.numpy.float64'>), kwargs = {}
distrax> assertion_exc = AssertionError('Error in type compatibility check: input 0 has type float32 but expected float64.')
distrax> value_exc = None
distrax> error_msg = '[Chex] Assertion assert_type failed: Error in type compatibility check: input 0 has type float32 but expected float64.'
distrax> default_msg = 'Assertion assert_type failed: '
distrax> 
distrax>     def _assert_on_host(*args,
distrax>                         custom_message: Optional[str] = None,
distrax>                         custom_message_format_vars: Sequence[Any] = (),
distrax>                         include_default_message: bool = True,
distrax>                         exception_type: Type[Exception] = AssertionError,
distrax>                         **kwargs) -> None:
distrax>       # Format error's stack trace to remove Chex' internal frames.
distrax>       assertion_exc = None
distrax>       value_exc = None
distrax>       try:
distrax>         assert_fn(*args, **kwargs)
distrax>       except AssertionError as e:
distrax>         assertion_exc = e
distrax>       except ValueError as e:
distrax>         value_exc = e
distrax>       finally:
distrax>         if value_exc is not None:
distrax>           raise ValueError(str(value_exc))
distrax>     
distrax>         if assertion_exc is not None:
distrax>           # Format the exception message.
distrax>           error_msg = str(assertion_exc)
distrax>     
distrax>           # Include only the name of the outermost chex assertion.
distrax>           if error_msg.startswith(ERR_PREFIX):
distrax>             error_msg = error_msg[error_msg.find("failed:") + len("failed:"):]
distrax>     
distrax>           # Whether to include the default error message.
distrax>           default_msg = (f"Assertion {name} failed: "
distrax>                          if include_default_message else "")
distrax>           error_msg = f"{ERR_PREFIX}{default_msg}{error_msg}"
distrax>     
distrax>           # Whether to include a custom error message.
distrax>           if custom_message:
distrax>             if custom_message_format_vars:
distrax>               custom_message = custom_message.format(*custom_message_format_vars)
distrax>             error_msg = f"{error_msg} [{custom_message}]"
distrax>     
distrax> >         raise exception_type(error_msg)
distrax> E         AssertionError: [Chex] Assertion assert_type failed: Error in type compatibility check: input 0 has type float32 but expected float64.
distrax> 
distrax> /nix/store/0h9rhxq0mj1y474g3zafm9arkrq41lq8-python3.11-chex-0.1.86/lib/python3.11/site-packages/chex/_src/asserts_internal.py:196: AssertionError
```

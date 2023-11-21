From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.distrax: 0.1.4 -> 0.1.5
Date: Tue, 21 Nov 2023 16:21:41 +0000
Message-ID: <268921.c1821244167@nixpkgs.nixlore.dev>
In-Reply-To: <268921@nixpkgs.nixlore.dev>
References: <268921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268921#issuecomment-1821244167
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to disable these three tests.

- JointTest.test_nested_distributions__with_device
- JointTest.test_nested_distributions__without_device
- JointTest.test_nested_distributions__without_jit
error log on aarch64-linux
```
=================================== FAILURES ===================================
_______________ JointTest.test_nested_distributions__with_device _______________
self = <distrax._src.distributions.joint_test.JointTest testMethod=test_nested_distributions__with_device>
    @chex.all_variants
    def test_nested_distributions(self):
      distributions, inputs = _make_nested_distributions_and_inputs()
      joint = Joint(distributions)
    
      key = jax.random.PRNGKey(0)
      subkeys = jax.random.split(key, 6)
    
      with self.subTest('sample'):
        actuals = self.variant(joint.sample)(seed=key)
        assert isinstance(actuals, dict)
        assert isinstance(actuals['categoricals'], list)
        assert isinstance(actuals['normals'], tuple)
        assert isinstance(actuals['multivariate'], jnp.ndarray)
    
        flat_actuals = tree.flatten(actuals)
        flat_dists = tree.flatten(distributions)
        for actual, dist, subkey in zip(flat_actuals, flat_dists, subkeys):
          expected = dist.sample(seed=subkey)
          np.testing.assert_allclose(actual, expected, rtol=1e-6)
    
      with self.subTest('log_prob'):
        actual = self.variant(joint.log_prob)(inputs)
        flat_dists = tree.flatten(distributions)
        flat_inputs = tree.flatten(inputs)
        log_probs = [dist.log_prob(x) for dist, x in zip(flat_dists, flat_inputs)]
        expected = sum(log_probs)
>       np.testing.assert_array_equal(actual, expected)
distrax/_src/distributions/joint_test.py:269: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
args = (<built-in function eq>, Array(-16.8070382, dtype=float64), Array(-16.8070382, dtype=float64))
kwds = {'err_msg': '', 'header': 'Arrays are not equal', 'strict': False, 'verbose': True}
    @wraps(func)
    def inner(*args, **kwds):
        with self._recreate_cm():
>           return func(*args, **kwds)
E           AssertionError: 
E           Arrays are not equal
E           
E           Mismatched elements: 1 / 1 (100%)
E           Max absolute difference: 3.55271368e-15
E           Max relative difference: 2.11382496e-16
E            x: array(-16.807038)
E            y: array(-16.807038)
/nix/store/7ahkv87jj59z90yal5dcrgagz58cqmz6-python3-3.11.6/lib/python3.11/contextlib.py:81: AssertionError
_____________ JointTest.test_nested_distributions__without_device ______________
self = <distrax._src.distributions.joint_test.JointTest testMethod=test_nested_distributions__without_device>
    @chex.all_variants
    def test_nested_distributions(self):
      distributions, inputs = _make_nested_distributions_and_inputs()
      joint = Joint(distributions)
    
      key = jax.random.PRNGKey(0)
      subkeys = jax.random.split(key, 6)
    
      with self.subTest('sample'):
        actuals = self.variant(joint.sample)(seed=key)
        assert isinstance(actuals, dict)
        assert isinstance(actuals['categoricals'], list)
        assert isinstance(actuals['normals'], tuple)
        assert isinstance(actuals['multivariate'], jnp.ndarray)
    
        flat_actuals = tree.flatten(actuals)
        flat_dists = tree.flatten(distributions)
        for actual, dist, subkey in zip(flat_actuals, flat_dists, subkeys):
          expected = dist.sample(seed=subkey)
          np.testing.assert_allclose(actual, expected, rtol=1e-6)
    
      with self.subTest('log_prob'):
        actual = self.variant(joint.log_prob)(inputs)
        flat_dists = tree.flatten(distributions)
        flat_inputs = tree.flatten(inputs)
        log_probs = [dist.log_prob(x) for dist, x in zip(flat_dists, flat_inputs)]
        expected = sum(log_probs)
>       np.testing.assert_array_equal(actual, expected)
distrax/_src/distributions/joint_test.py:269: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
args = (<built-in function eq>, Array(-16.8070382, dtype=float64), Array(-16.8070382, dtype=float64))
kwds = {'err_msg': '', 'header': 'Arrays are not equal', 'strict': False, 'verbose': True}
    @wraps(func)
    def inner(*args, **kwds):
        with self._recreate_cm():
>           return func(*args, **kwds)
E           AssertionError: 
E           Arrays are not equal
E           
E           Mismatched elements: 1 / 1 (100%)
E           Max absolute difference: 3.55271368e-15
E           Max relative difference: 2.11382496e-16
E            x: array(-16.807038)
E            y: array(-16.807038)
/nix/store/7ahkv87jj59z90yal5dcrgagz58cqmz6-python3-3.11.6/lib/python3.11/contextlib.py:81: AssertionError
_______________ JointTest.test_nested_distributions__without_jit _______________
self = <distrax._src.distributions.joint_test.JointTest testMethod=test_nested_distributions__without_jit>
    @chex.all_variants
    def test_nested_distributions(self):
      distributions, inputs = _make_nested_distributions_and_inputs()
      joint = Joint(distributions)
    
      key = jax.random.PRNGKey(0)
      subkeys = jax.random.split(key, 6)
    
      with self.subTest('sample'):
        actuals = self.variant(joint.sample)(seed=key)
        assert isinstance(actuals, dict)
        assert isinstance(actuals['categoricals'], list)
        assert isinstance(actuals['normals'], tuple)
        assert isinstance(actuals['multivariate'], jnp.ndarray)
    
        flat_actuals = tree.flatten(actuals)
        flat_dists = tree.flatten(distributions)
        for actual, dist, subkey in zip(flat_actuals, flat_dists, subkeys):
          expected = dist.sample(seed=subkey)
          np.testing.assert_allclose(actual, expected, rtol=1e-6)
    
      with self.subTest('log_prob'):
        actual = self.variant(joint.log_prob)(inputs)
        flat_dists = tree.flatten(distributions)
        flat_inputs = tree.flatten(inputs)
        log_probs = [dist.log_prob(x) for dist, x in zip(flat_dists, flat_inputs)]
        expected = sum(log_probs)
>       np.testing.assert_array_equal(actual, expected)
distrax/_src/distributions/joint_test.py:269: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
args = (<built-in function eq>, Array(-16.8070382, dtype=float64), Array(-16.8070382, dtype=float64))
kwds = {'err_msg': '', 'header': 'Arrays are not equal', 'strict': False, 'verbose': True}
    @wraps(func)
    def inner(*args, **kwds):
        with self._recreate_cm():
>           return func(*args, **kwds)
E           AssertionError: 
E           Arrays are not equal
E           
E           Mismatched elements: 1 / 1 (100%)
E           Max absolute difference: 3.55271368e-15
E           Max relative difference: 2.11382496e-16
E            x: array(-16.807038)
E            y: array(-16.807038)
/nix/store/7ahkv87jj59z90yal5dcrgagz58cqmz6-python3-3.11.6/lib/python3.11/contextlib.py:81: AssertionError
```
